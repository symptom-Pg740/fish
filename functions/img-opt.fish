function img-opt --description 'Optimize images recursively'
    # Configuration
    set MAX_SIZE 1000
    set TARGET_FORMAT "avif"
    set QUALITY 30

    echo "🚀 Starting media optimization in (pwd)..."

    # Find images, excluding those already marked as '-original' or the target format
    find . -type f -regextype posix-extended -iregex '.*\.(jpg|jpeg|png|webp|tiff)' | grep -v "\-original\." | while read -l file
        # Get the extension and the base name
        set extension (string split -r -m1 . $file)[2]
        set basename (string replace -r '\.[^\.]+$' '' $file)
        
        set original_backup "$basename-original.$extension"
        set optimized_output "$basename.$TARGET_FORMAT"

        echo "Processing: $file"

        # 1. Rename the original file first
        mv "$file" "$original_backup"

        # 2. Run the optimization (Using 'convert' for ImageMagick 6 compatibility)
        convert "$original_backup" -resize "$MAX_SIZE"x"$MAX_SIZE"> -strip -quality $QUALITY "$optimized_output"

        if test $status -eq 0
            echo "✅ Created: $optimized_output"
            echo "📦 Archived original to: $original_backup"
        else
            echo "❌ Failed to process $file. Restoring original name..."
            mv "$original_backup" "$file"
        end
    end

    echo "🎉 All done!"
end