# fix for screen readers
if grep -Fqa 'accessibility=' /proc/cmdline &> /dev/null; then
    setopt SINGLE_LINE_ZLE
fi

# brcm-firmware-script
if [[ $(tty) == "/dev/tty1" ]]; then
    /usr/bin/brcmfw
fi
