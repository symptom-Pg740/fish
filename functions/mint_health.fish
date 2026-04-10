function mint_health
    echo "Linux Mint Health & Security Report"
    echo "Generated at: "(date)
    echo "=================================="
    echo

    echo "Mint Version:"
    if test -f /etc/linuxmint/info
        cat /etc/linuxmint/info
    else
        lsb_release -a
    end
    echo

    echo "Kernel:"
    uname -a
    echo

    echo "System Updates:"
    if type -q apt
        apt list --upgradable 2>/dev/null
    else
        echo "APT not available"
    end
    echo

    echo "Security Updates:"
    if type -q unattended-upgrades
        unattended-upgrades --dry-run --debug 2>/dev/null | head -n 20
    else
        echo "unattended-upgrades not installed"
    end
    echo

    echo "Broken Packages:"
    apt --fix-broken install -s 2>/dev/null | grep -i broken || echo "No broken packages detected"
    echo

    echo "Held Packages:"
    apt-mark showhold || echo "No held packages"
    echo

    echo "Failed Systemd Services:"
    systemctl --failed || echo "No failed services"
    echo

    echo "Disk Health:"
    df -h
    echo

    echo "Filesystem Errors (last boot):"
    journalctl -p 3 -xb | head -n 20
    echo

    echo "SMART Disk Status:"
    if type -q smartctl
        for disk in /dev/sd? /dev/nvme?n1
            test -e $disk; and smartctl -H $disk
        end
    else
        echo "smartmontools not installed"
    end
    echo

    echo "Firewall Status:"
    if type -q ufw
        ufw status verbose
    else
        echo "ufw not installed"
    end
    echo

    echo "Open Network Ports:"
    ss -tulnp
    echo

    echo "Startup Applications:"
    ls ~/.config/autostart 2>/dev/null || echo "No user autostart entries"
    echo

    echo "Timeshift Backups:"
    if type -q timeshift
        timeshift --list
    else
        echo "Timeshift not installed"
    end
    echo

    echo "PATH:"
    printf "%s\n" $PATH
end
