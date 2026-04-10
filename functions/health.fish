function health
    set timestamp (date "+%Y-%m-%d_%H-%M-%S")
    set outfile ~/Desktop/system_health_$timestamp.txt

    echo "System Health Report" > $outfile
    echo "Generated at: "(date) >> $outfile
    echo "==================================" >> $outfile
    echo >> $outfile

    echo "Hostname:" >> $outfile
    hostname >> $outfile
    echo >> $outfile

    echo "Uptime:" >> $outfile
    uptime >> $outfile
    echo >> $outfile

    echo "CPU Info:" >> $outfile
    lscpu | sed -n '1,10p' >> $outfile
    echo >> $outfile

    echo "Memory Usage:" >> $outfile
    free -h >> $outfile
    echo >> $outfile

    echo "Disk Usage:" >> $outfile
    df -h >> $outfile
    echo >> $outfile

    echo "Top Processes (CPU):" >> $outfile
    ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 10 >> $outfile
    echo >> $outfile

    if type -q sensors
        echo "Temperatures:" >> $outfile
        sensors >> $outfile
        echo >> $outfile
    end

    if test -d /sys/class/power_supply
        echo "Battery Status:" >> $outfile
        for bat in /sys/class/power_supply/BAT*
            if test -f $bat/capacity
                echo (basename $bat)": "(cat $bat/capacity)"%" >> $outfile
            end
        end
        echo >> $outfile
    end

    echo "Network Interfaces:" >> $outfile
    ip -brief addr >> $outfile
    echo >> $outfile

    echo "Open Ports:" >> $outfile
    ss -tuln >> $outfile
    echo >> $outfile

    echo "PATH:" >> $outfile
    echo $PATH | tr ' ' '\n' >> $outfile
    echo >> $outfile

    echo "Report saved to:"
    echo $outfile
end
