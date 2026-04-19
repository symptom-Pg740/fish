function hunt_domains
    # Setup variables
    set -l chars a b c d e f g h i j k l m n o p q r s t u v w x y z
    set -l log_file "available_domains.txt"
    set -l suffix "menu.com"

    echo "Starting search for * * * $suffix..."
    echo "Logging available domains to: $log_file"
    echo "---"

    # Triple loop for three-letter combinations
    for i in $chars
        for j in $chars
            for k in $chars
                set -l domain "$i$j$k$suffix"
                
                # Check WHOIS (quiet mode)
                # We check for common "available" strings like "No match" or "NOT FOUND"
                if whois $domain | grep -qiE "No match|NOT FOUND|No Data Found"
                    echo "[+] $domain is available!"
                    echo $domain >> $log_file
                else
                    echo "[-] $domain is taken."
                end

                # Rate Limiting: Random sleep between 1.5 to 4 seconds
                # This helps prevent WHOIS servers from blacklisting your IP
                set -l delay (random 1.5 4.0)
                sleep $delay
            end
        end
    end
end

# Run the function
hunt_domains
