# Shown at login: board address, last login and system state.
# Install as /etc/profile.d/login.sh.
case $- in *i*) (
	[ -t 1 ] || exit 0
	tty=$(tty)
	# Remove the boot splash; the console keeps the lines behind it reserved until then
	case $tty in /dev/console|/dev/tty1) printf '\033[r\033[H\033[J' ;; esac

	# /var/log is in memory, so keep the last login where it survives a restart
	last=/var/lib/last-login
	from=${SSH_CLIENT:-}
	from=${from%% *}
	ips=$(ip -4 -o addr show scope global | awk '{ sub("/.*", "", $4); printf "%s%s (%s)", s, $4, $2; s = ", " }')

	echo
	echo "  $(hostname), Linux $(uname -r | cut -d- -f1)"
	echo "  FPGA        $(cat /sys/class/fpga_manager/fpga0/state 2>/dev/null || echo unknown)"
	echo "  Board IP    ${ips:-no network}"
	echo "  Last login  $(cat $last 2>/dev/null || echo none recorded)"
	echo "  Time        $(date '+%a %d %b %Y %H:%M %Z')"
	echo "  Uptime      $(awk '{ m = int($1 / 60); printf "%dd %dh %dm", m / 1440, m % 1440 / 60, m % 60 }' /proc/uptime)"
	echo "  Memory      $(awk '/^MemTotal/ { t = $2 } /^MemAvail/ { a = $2 } END { printf "%d of %d MB free", a / 1024, t / 1024 }' /proc/meminfo)"
	df -h / | awk 'END { print "  Disk (/)    " $4 " of " $2 " free" }'
	echo

	[ "$(id -u)" != 0 ] || { mkdir -p ${last%/*}; echo "$(date '+%a %d %b %Y %H:%M') from ${from:-$tty}" > $last; }
) ;; esac
