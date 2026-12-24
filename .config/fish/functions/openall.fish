function openall --description 'Open all files in a folder'
    set -l dir $argv[1]
    test -n "$dir"; or set dir .

    find $dir -maxdepth 1 -type f -not -name '.*' \
        -exec sh -c 'for f; do setsid -f xdg-open "$f" >/dev/null 2>&1; done' sh {} +
end