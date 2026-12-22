/*
 * DR1M90-EVM Lightweight Web Console (HTTP + RFC6455 WebSocket + PTY)
 * Zero external dependencies — compiles with aarch64-linux-gnu-gcc -O2 -Wall webconsole.c -lutil -o webconsole
 */
#define _GNU_SOURCE
#include <arpa/inet.h>
#include <errno.h>
#include <fcntl.h>
#include <netinet/in.h>
#include <poll.h>
#include <pty.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/socket.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <unistd.h>

/* ---- Minimal SHA-1 (RFC 3174) for WebSocket Sec-WebSocket-Accept ---- */
static uint32_t rol32(uint32_t v, int bits) { return (v << bits) | (v >> (32 - bits)); }

static void sha1(const uint8_t *data, size_t len, uint8_t out[20]) {
    uint32_t h0 = 0x67452301, h1 = 0xEFCDAB89, h2 = 0x98BADCFE, h3 = 0x10325476, h4 = 0xC3D2E1F0;
    size_t ml = len * 8;
    size_t padded = ((len + 9 + 63) / 64) * 64;
    uint8_t *buf = calloc(1, padded);
    if (!buf) return;
    memcpy(buf, data, len);
    buf[len] = 0x80;
    for (int i = 0; i < 8; i++) buf[padded - 1 - i] = (uint8_t)(ml >> (i * 8));

    for (size_t off = 0; off < padded; off += 64) {
        uint32_t w[80];
        for (int i = 0; i < 16; i++)
            w[i] = ((uint32_t)buf[off + i*4] << 24) | ((uint32_t)buf[off + i*4 + 1] << 16) |
                   ((uint32_t)buf[off + i*4 + 2] << 8) | buf[off + i*4 + 3];
        for (int i = 16; i < 80; i++)
            w[i] = rol32(w[i-3] ^ w[i-8] ^ w[i-14] ^ w[i-16], 1);
        uint32_t a = h0, b = h1, c = h2, d = h3, e = h4;
        for (int i = 0; i < 80; i++) {
            uint32_t f, k;
            if (i < 20)      { f = (b & c) | ((~b) & d); k = 0x5A827999; }
            else if (i < 40) { f = b ^ c ^ d;            k = 0x6ED9EBA1; }
            else if (i < 60) { f = (b & c) | (b & d) | (c & d); k = 0x8F1BBCDC; }
            else             { f = b ^ c ^ d;            k = 0xCA62C1D6; }
            uint32_t t = rol32(a, 5) + f + e + k + w[i];
            e = d; d = c; c = rol32(b, 30); b = a; a = t;
        }
        h0 += a; h1 += b; h2 += c; h3 += d; h4 += e;
    }
    free(buf);
    uint32_t h[5] = { h0, h1, h2, h3, h4 };
    for (int i = 0; i < 5; i++) {
        out[i*4]   = (h[i] >> 24) & 0xFF;
        out[i*4+1] = (h[i] >> 16) & 0xFF;
        out[i*4+2] = (h[i] >> 8)  & 0xFF;
        out[i*4+3] =  h[i]        & 0xFF;
    }
}

static void base64_encode(const uint8_t *in, size_t len, char *out) {
    static const char tbl[] = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
    size_t i = 0, j = 0;
    while (i < len) {
        uint32_t a = i < len ? in[i++] : 0;
        uint32_t b = i < len ? in[i++] : 0;
        uint32_t c = i < len ? in[i++] : 0;
        uint32_t t = (a << 16) | (b << 8) | c;
        out[j++] = tbl[(t >> 18) & 63];
        out[j++] = tbl[(t >> 12) & 63];
        out[j++] = (i > len + 1) ? '=' : tbl[(t >> 6) & 63];
        out[j++] = (i > len)     ? '=' : tbl[t & 63];
    }
    if (len % 3 == 1) { out[j-2] = '='; out[j-1] = '='; }
    else if (len % 3 == 2) { out[j-1] = '='; }
    out[j] = '\0';
}

/* ---- Embedded Web UI (xterm.js CDN + built-in offline fallback) ---- */
static const char INDEX_HTML[] =
"<!DOCTYPE html><html lang=\"en\"><head><meta charset=\"utf-8\">"
"<meta name=\"viewport\" content=\"width=device-width,initial-scale=1\">"
"<title>DR1M90-EVM Web Console</title>"
"<link rel=\"stylesheet\" href=\"https://cdn.jsdelivr.net/npm/xterm@5.3.0/css/xterm.css\">"
"<style>"
"*{box-sizing:border-box;margin:0;padding:0}"
"html,body{height:100%;background:#0d1117;color:#c9d1d9;font-family:system-ui,-apple-system,sans-serif;display:flex;flex-direction:column}"
"#bar{display:flex;align-items:center;justify-content:space-between;padding:8px 14px;background:#161b22;border-bottom:1px solid #30363d;font-size:13px}"
"#bar .title{font-weight:600;color:#58a6ff;letter-spacing:.3px}"
"#bar .right{display:flex;align-items:center;gap:10px}"
"#status{padding:2px 8px;border-radius:12px;font-size:12px;background:#30363d}"
"#status.ok{background:#1f6feb;color:#fff}#status.err{background:#da3633;color:#fff}"
"button{background:#21262d;color:#c9d1d9;border:1px solid #30363d;border-radius:6px;padding:4px 10px;cursor:pointer;font-size:12px}"
"button:hover{background:#30363d}"
"#term{flex:1;padding:6px;overflow:hidden}"
"#fallback{display:none;flex:1;flex-direction:column;padding:8px;gap:6px;overflow:hidden}"
"#fb-out{flex:1;background:#010409;color:#3fb950;font:14px/1.35 monospace;padding:10px;overflow:auto;white-space:pre-wrap;border:1px solid #30363d;border-radius:6px}"
"#fb-in{background:#161b22;color:#c9d1d9;border:1px solid #30363d;border-radius:6px;padding:8px;font:14px monospace}"
"</style></head><body>"
"<div id=\"bar\"><span class=\"title\">DR1M90-EVM Web Console</span>"
"<div class=\"right\"><span id=\"status\">Connecting...</span>"
"<button onclick=\"location.reload()\">Reconnect</button></div></div>"
"<div id=\"term\"></div>"
"<div id=\"fallback\"><pre id=\"fb-out\"></pre><input id=\"fb-in\" placeholder=\"Type command and press Enter (offline fallback mode)...\" autofocus></div>"
"<script src=\"https://cdn.jsdelivr.net/npm/xterm@5.3.0/lib/xterm.js\"></script>"
"<script src=\"https://cdn.jsdelivr.net/npm/xterm-addon-fit@0.8.0/lib/xterm-addon-fit.js\"></script>"
"<script>"
"const st=document.getElementById('status');"
"const wsUrl=(location.protocol==='https:'?'wss://':'ws://')+location.host+'/ws';"
"const ws=new WebSocket(wsUrl);"
"ws.binaryType='arraybuffer';"
"if(window.Terminal){"
"  const term=new Terminal({cursorBlink:true,fontSize:14,theme:{background:'#0d1117',foreground:'#c9d1d9'}});"
"  const fit=new FitAddon.FitAddon();term.loadAddon(fit);"
"  term.open(document.getElementById('term'));fit.fit();"
"  const sendResize=()=>{if(ws.readyState===1)ws.send('\\x01'+term.cols+'x'+term.rows);};"
"  window.addEventListener('resize',()=>{fit.fit();sendResize();});"
"  term.onData(d=>{if(ws.readyState===1)ws.send(d);});"
"  ws.onopen=()=>{st.textContent='Connected';st.className='ok';sendResize();term.focus();};"
"  ws.onmessage=e=>{term.write(typeof e.data==='string'?e.data:new Uint8Array(e.data));};"
"  ws.onclose=()=>{st.textContent='Disconnected';st.className='err';term.write('\\r\\n\\x1b[31m[Connection closed]\\x1b[0m\\r\\n');};"
"}else{"
"  document.getElementById('term').style.display='none';"
"  const fb=document.getElementById('fallback');fb.style.display='flex';"
"  const out=document.getElementById('fb-out'),inp=document.getElementById('fb-in');"
"  const dec=new TextDecoder();"
"  ws.onopen=()=>{st.textContent='Connected (offline UI)';st.className='ok';};"
"  ws.onmessage=e=>{const t=typeof e.data==='string'?e.data:dec.decode(e.data);out.textContent+=t.replace(/\\x1b\\[[0-9;?]*[A-Za-z]/g,'');out.scrollTop=out.scrollHeight;};"
"  ws.onclose=()=>{st.textContent='Disconnected';st.className='err';};"
"  inp.addEventListener('keydown',e=>{if(e.key==='Enter'){ws.send(inp.value+'\\r');inp.value='';}});"
"}"
"</script></body></html>";

static int send_all(int fd, const void *buf, size_t len) {
    const uint8_t *p = buf;
    while (len > 0) {
        ssize_t n = send(fd, p, len, MSG_NOSIGNAL);
        if (n <= 0) {
            if (n < 0 && errno == EINTR) continue;
            return -1;
        }
        p += n;
        len -= (size_t)n;
    }
    return 0;
}

static int ws_send_frame(int fd, uint8_t opcode, const void *data, size_t len) {
    uint8_t hdr[10];
    size_t hlen = 0;
    hdr[hlen++] = 0x80 | (opcode & 0x0F);
    if (len < 126) {
        hdr[hlen++] = (uint8_t)len;
    } else if (len < 65536) {
        hdr[hlen++] = 126;
        hdr[hlen++] = (len >> 8) & 0xFF;
        hdr[hlen++] = len & 0xFF;
    } else {
        hdr[hlen++] = 127;
        for (int i = 7; i >= 0; i--) hdr[hlen++] = (len >> (i * 8)) & 0xFF;
    }
    if (send_all(fd, hdr, hlen) < 0) return -1;
    if (len > 0 && send_all(fd, data, len) < 0) return -1;
    return 0;
}

static int recv_exact(int fd, void *buf, size_t len) {
    uint8_t *p = buf;
    while (len > 0) {
        ssize_t n = recv(fd, p, len, 0);
        if (n <= 0) {
            if (n < 0 && errno == EINTR) continue;
            return -1;
        }
        p += n;
        len -= (size_t)n;
    }
    return 0;
}

static void handle_client(int cfd) {
    char req[4096];
    size_t rlen = 0;
    while (rlen < sizeof(req) - 1) {
        ssize_t n = recv(cfd, req + rlen, sizeof(req) - 1 - rlen, 0);
        if (n <= 0) return;
        rlen += (size_t)n;
        req[rlen] = '\0';
        if (strstr(req, "\r\n\r\n")) break;
    }

    char *ws_key_hdr = strcasestr(req, "Sec-WebSocket-Key:");
    if (!ws_key_hdr) {
        char hdr[256];
        int hlen = snprintf(hdr, sizeof(hdr),
            "HTTP/1.1 200 OK\r\nContent-Type: text/html; charset=utf-8\r\n"
            "Content-Length: %zu\r\nConnection: close\r\n\r\n", sizeof(INDEX_HTML) - 1);
        send_all(cfd, hdr, (size_t)hlen);
        send_all(cfd, INDEX_HTML, sizeof(INDEX_HTML) - 1);
        return;
    }

    /* Extract Sec-WebSocket-Key */
    ws_key_hdr += strlen("Sec-WebSocket-Key:");
    while (*ws_key_hdr == ' ' || *ws_key_hdr == '\t') ws_key_hdr++;
    char key[128] = {0};
    size_t ki = 0;
    while (*ws_key_hdr && *ws_key_hdr != '\r' && *ws_key_hdr != '\n' && ki < sizeof(key) - 1)
        key[ki++] = *ws_key_hdr++;

    char concat[256];
    snprintf(concat, sizeof(concat), "%s258EAFA5-E914-47DA-95CA-C5AB0DC85B11", key);
    uint8_t digest[20];
    sha1((const uint8_t *)concat, strlen(concat), digest);
    char accept[64];
    base64_encode(digest, 20, accept);

    char resp[256];
    int rsz = snprintf(resp, sizeof(resp),
        "HTTP/1.1 101 Switching Protocols\r\nUpgrade: websocket\r\n"
        "Connection: Upgrade\r\nSec-WebSocket-Accept: %s\r\n\r\n", accept);
    if (send_all(cfd, resp, (size_t)rsz) < 0) return;

    /* Spawn PTY with /bin/login */
    int pty_fd = -1;
    struct winsize ws = { .ws_row = 24, .ws_col = 80 };
    pid_t pid = forkpty(&pty_fd, NULL, NULL, &ws);
    if (pid < 0) return;
    if (pid == 0) {
        setenv("TERM", "xterm-256color", 1);
        execl("/bin/login", "login", NULL);
        execl("/bin/sh", "sh", "-l", NULL);
        _exit(127);
    }

    struct pollfd pfds[2] = {
        { .fd = cfd,    .events = POLLIN },
        { .fd = pty_fd, .events = POLLIN }
    };

    uint8_t buf[4096];
    while (poll(pfds, 2, -1) > 0) {
        if (pfds[1].revents & (POLLIN | POLLHUP)) {
            ssize_t n = read(pty_fd, buf, sizeof(buf));
            if (n <= 0) break;
            if (ws_send_frame(cfd, 0x2, buf, (size_t)n) < 0) break;
        }
        if (pfds[0].revents & (POLLIN | POLLHUP | POLLERR)) {
            uint8_t h[2];
            if (recv_exact(cfd, h, 2) < 0) break;
            uint8_t opcode = h[0] & 0x0F;
            int masked = (h[1] & 0x80) != 0;
            uint64_t plen = h[1] & 0x7F;
            if (plen == 126) {
                uint8_t ext[2];
                if (recv_exact(cfd, ext, 2) < 0) break;
                plen = ((uint64_t)ext[0] << 8) | ext[1];
            } else if (plen == 127) {
                uint8_t ext[8];
                if (recv_exact(cfd, ext, 8) < 0) break;
                plen = 0;
                for (int i = 0; i < 8; i++) plen = (plen << 8) | ext[i];
            }
            uint8_t mask[4] = {0};
            if (masked && recv_exact(cfd, mask, 4) < 0) break;
            if (plen > 65536) break;
            uint8_t *payload = plen ? malloc((size_t)plen + 1) : NULL;
            if (plen && (!payload || recv_exact(cfd, payload, (size_t)plen) < 0)) {
                free(payload);
                break;
            }
            if (payload) {
                if (masked) for (size_t i = 0; i < plen; i++) payload[i] ^= mask[i & 3];
                payload[plen] = '\0';
            }
            if (opcode == 0x8) { /* Close */
                free(payload);
                break;
            } else if (opcode == 0x9) { /* Ping -> Pong */
                ws_send_frame(cfd, 0xA, payload, (size_t)plen);
            } else if ((opcode == 0x1 || opcode == 0x2) && payload && plen > 0) {
                if (payload[0] == 0x01) {
                    unsigned int cols = 80, rows = 24;
                    if (sscanf((char *)payload + 1, "%ux%u", &cols, &rows) == 2 && cols > 0 && rows > 0) {
                        struct winsize nws = { .ws_row = (unsigned short)rows, .ws_col = (unsigned short)cols };
                        ioctl(pty_fd, TIOCSWINSZ, &nws);
                    }
                } else {
                    if (write(pty_fd, payload, (size_t)plen) < 0) {
                        free(payload);
                        break;
                    }
                }
            }
            free(payload);
        }
    }

    kill(pid, SIGHUP);
    close(pty_fd);
    waitpid(pid, NULL, WNOHANG);
}

int main(int argc, char **argv) {
    int port = 7681;
    if (argc >= 3 && strcmp(argv[1], "-p") == 0) port = atoi(argv[2]);

    signal(SIGCHLD, SIG_IGN);
    signal(SIGPIPE, SIG_IGN);

    int sfd = socket(AF_INET, SOCK_STREAM, 0);
    if (sfd < 0) { perror("socket"); return 1; }
    int opt = 1;
    setsockopt(sfd, SOL_SOCKET, SO_REUSEADDR, &opt, sizeof(opt));

    struct sockaddr_in addr = {0};
    addr.sin_family = AF_INET;
    addr.sin_addr.s_addr = htonl(INADDR_ANY);
    addr.sin_port = htons((uint16_t)port);
    if (bind(sfd, (struct sockaddr *)&addr, sizeof(addr)) < 0) { perror("bind"); return 1; }
    if (listen(sfd, 16) < 0) { perror("listen"); return 1; }

    fprintf(stderr, "DR1M90-EVM webconsole listening on 0.0.0.0:%d\n", port);
    for (;;) {
        int cfd = accept(sfd, NULL, NULL);
        if (cfd < 0) {
            if (errno == EINTR) continue;
            break;
        }
        pid_t pid = fork();
        if (pid == 0) {
            close(sfd);
            handle_client(cfd);
            close(cfd);
            _exit(0);
        }
        close(cfd);
    }
    return 0;
}
