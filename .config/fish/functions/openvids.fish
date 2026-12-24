function openvids --description 'Open all videos in a folder'
    set -l dir $argv[1]
    test -n "$dir"; or set dir .

    find $dir -maxdepth 1 -type f \
        \( -iname '*.mp4' -o -iname '*.mkv' -o -iname '*.webm' -o -iname '*.mov' -o -iname '*.avi' \) \
        -exec sh -c 'for f; do setsid -f mpv "$f" >/dev/null 2>&1; done' sh {} +
end