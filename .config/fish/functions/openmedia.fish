function openmedia --description 'Open all videos and images in a folder'
    set -l dir $argv[1]
    test -n "$dir"; or set dir .

    find $dir -maxdepth 1 -type f \
        \( -iname '*.mp4' -o -iname '*.mkv' -o -iname '*.webm' -o -iname '*.mov' -o -iname '*.avi' \
        -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' \) \
        -exec sh -c 'for f; do setsid -f mpv --image-display-duration=inf "$f" >/dev/null 2>&1; done' sh {} +
end