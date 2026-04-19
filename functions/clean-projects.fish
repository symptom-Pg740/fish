function clean-projects --description "Deep clean JS, Laravel, and PHP artifacts"
    set -l target_dir "."
    
    if test (pwd) = $HOME
        echo (set_color red)"Error: Don't run this in your home directory!"(set_color normal)
        return 1
    end

    echo (set_color blue)"Scanning for bloat in: "(pwd)(set_color normal)
    
    set -l deleted 0
    set -l total_bytes 0

    # FOLDERS to nukes
    set -l folder_targets node_modules dist .next build out .turbo .cache .vercel \
                         vendor storage/framework/views storage/framework/cache \
                         storage/framework/sessions .phpunit.cache

    # 1. Clean Folders
    set -l find_args -type d \( -name $folder_targets[1]
    for folder in $folder_targets[2..-1]
        set find_args $find_args -o -name $folder
    end
    set find_args $find_args \)

    for dir in (find "$target_dir" $find_args -prune 2>/dev/null)
        set -l size (du -sb "$dir" 2>/dev/null | cut -f1)
        if test -n "$size"
            set total_bytes (math "$total_bytes + $size")
            set deleted (math $deleted + 1)
            echo (set_color yellow)"Removing Folder:"(set_color normal) "$dir "(set_color cyan)"("(math -s1 "$size / 1048576")" MB)"(set_color normal)
            rm -rf "$dir"
        end
    end

    # 2. Clean Specific Files (Logs & TS Info)
    # We look for .log files and .tsbuildinfo files
    for file in (find "$target_dir" -type f \( -name "*.log" -o -name "*.tsbuildinfo" \) 2>/dev/null)
        set -l size (stat -c%s "$file" 2>/dev/null; or stat -f%z "$file" 2>/dev/null)
        if test -n "$size"
            set total_bytes (math "$total_bytes + $size")
            echo (set_color magenta)"Deleting File:"(set_color normal) "$file "(set_color cyan)"("(math -s1 "$size / 1024")" KB)"(set_color normal)
            rm -f "$file"
        end
    end
    
    if test $deleted -eq 0 -a $total_bytes -eq 0
        echo (set_color green)"✨ Everything is already clean!"(set_color normal)
    else
        set -l total_mb (math -s2 "$total_bytes / 1048576")
        echo (set_color green)"Done! Freed $total_mb MB"(set_color normal)
    end
end