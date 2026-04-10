function myip
    # --- Colors ---
    set RED '\033[0;31m'
    set GREEN '\033[0;32m'
    set YELLOW '\033[1;33m'
    set BLUE '\033[0;34m'
    set CYAN '\033[0;36m'
    set NC '\033[0m'
    set BOLD '\033[1m'

    # --- Helper Functions ---
    function print_header
        printf "$BOLD$BLUE========================================$NC\n"
        printf "$BOLD$CYAN  %s$NC\n" $argv
        printf "$BOLD$BLUE========================================$NC\n"
    end

    function print_section
        printf "\n$BOLD$YELLOW>>> %s$NC\n" $argv
    end

    # --- Main Output ---
    clear
    print_header "NETWORK INFORMATION DASHBOARD"
    printf "Hostname: $GREEN%s$NC\n" (hostname)
    printf "Date: $GREEN%s$NC\n" (date)

    # 1. Public IP Address
    print_section "Public IP (External)"
    if command -v curl > /dev/null
        set PUBLIC_IP (curl -s --max-time 2 https://ifconfig.me/ip 2>/dev/null)
        if test -z "$PUBLIC_IP"
            set PUBLIC_IP (curl -s --max-time 2 https://ipify.org 2>/dev/null)
        end
        if test -z "$PUBLIC_IP"
            printf "External IP: $REDUnable to fetch$NC\n"
        else
            printf "External IP: $GREEN%s$NC\n" $PUBLIC_IP
        end
    else if command -v wget > /dev/null
        set PUBLIC_IP (wget -qO- --timeout=2 https://ifconfig.me/ip 2>/dev/null)
        printf "External IP: $GREEN%s$NC\n" $PUBLIC_IP
    else
        printf "$REDcurl or wget not installed. Cannot fetch public IP.$NC\n"
    end

    # 2. Local Interfaces & IPs
    print_section "Local Interfaces & IPs"
    ip -br addr show | while read -l line
        set IFACE (echo $line | awk '{print $1}')
        set STATE (echo $line | awk '{print $2}')
        set IPS (echo $line | cut -d' ' -f3-)
        
        if test "$STATE" = "UP"
            set STATE_COLOR "$GREEN"
        else
            set STATE_COLOR "$RED"
        end
        
        printf "Interface: $BOLD%s$NC | State: $STATE_COLOR%s$NC\n" $IFACE $STATE
        printf "  Addresses: $CYAN%s$NC\n" $IPS
    end

    # 3. Gateway & Routing
    print_section "Gateway & Routing"
    set DEFAULT_GATEWAY (ip route | grep default | awk '{print $3}')
    printf "Default Gateway: $GREEN%s$NC\n" $DEFAULT_GATEWAY
    printf "\nRouting Table (Top 5):\n"
    ip route | head -n 5 | sed 's/^/  /'

    # 4. DNS Servers
    print_section "DNS Servers"
    if command -v resolvectl > /dev/null
        resolvectl status | grep -A 1 "DNS Servers" | grep -v "DNS Servers" | sed 's/^/  /'
    else
        grep nameserver /etc/resolv.conf | awk '{print "  " $2}'
    end

    # 5. Connected Devices (ARP/Neighbors)
    print_section "Connected Devices (Local Network)"
    printf "IP Address $NC | $NCMAC Address $NC | $NCInterface $NC | $NCState\n"
    printf "------------------------------------------------------------\n"
    ip neigh show | grep -v "FAILED" | while read -l line
        set IP (echo $line | awk '{print $1}')
        set DEV (echo $line | awk '{print $5}')
        set MAC (echo $line | awk '{print $3}')
        set STATE (echo $line | awk '{print $2}')
        printf "  %-15s | %-17s | %-10s | %s\n" $IP $MAC $DEV $STATE
    end

    # 6. Active Connections (Summary)
    print_section "Active Network Connections (Summary)"
    if command -v ss > /dev/null
        printf "Established TCP Connections:\n"
        ss -tun state established | head -n 10 | sed 's/^/  /'
        set COUNT (ss -tun state established | wc -l)
        # Use string trim to remove whitespace from wc output before math
        printf "  $GREENTotal Established Connections: %d$NC\n" (math (string trim $COUNT) - 1)
    else
        printf "$REDss command not found.$NC\n"
    end

    # 7. Network Manager Info
    print_section "Network Manager Status"
    if command -v nmcli > /dev/null
        nmcli -t -f DEVICE,TYPE,STATE dev status | grep -v "lo" | while read -l line
            set dev (echo $line | cut -d':' -f1)
            set type (echo $line | cut -d':' -f2)
            set state (echo $line | cut -d':' -f3)
            printf "  $BOLD%s$NC (%s): $GREEN%s$NC\n" $dev $type $state
        end
    else
        printf "$YELLOWnmcli not available.$NC\n"
    end

    print_header "END OF REPORT"
    printf "\n"
end