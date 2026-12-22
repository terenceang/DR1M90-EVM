# Remove the boot splash at login. Install as /etc/profile.d/splash.sh.
# Without this the console keeps the lines behind the logo reserved.
case "$(tty)" in
	/dev/console|/dev/tty1) printf '\033[r\033[H\033[J' ;;
esac
