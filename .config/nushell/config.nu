$env.config.show_banner = false
$env.config.buffer_editor = ["emacs" "-nw"]

$env.EDITOR = "emacs -nw"
$env.VISUAL = "emacs -nw"
$env.LEDGER_FILE = ($nu.home-dir | path join "finance" "2026.journal")

let script_dirs = (
    ["sh" "ok"]
    | each {|name| $nu.home-dir | path join ".dotfiles" $name }
    | where {|root| $root | path exists }
    | each {|root| glob ($root | path expand | path join "**") --no-file }
    | flatten
    | where {|dir| "trash" not-in ($dir | path split) }
)

$env.PATH = (
    $env.PATH
    | prepend ($nu.home-dir | path join ".local" "bin")
    | append $script_dirs
    | uniq
)

if (which zoxide | is-not-empty) {
    let autoload = ($nu.data-dir | path join "vendor" "autoload")
    mkdir $autoload
    ^zoxide init nushell | save --force ($autoload | path join "zoxide.nu")
}

def --wrapped e [...args] { ^emacs -nw ...$args }
def --wrapped se [...args] { ^sudo emacs -nw ...$args }

def --env --wrapped y [...args] {
    let tmp = (mktemp -t "yazi-cwd.XXXXXX")
    ^yazi ...$args --cwd-file $tmp
    let cwd = (open --raw $tmp)
    if $cwd != "" and $cwd != $env.PWD and ($cwd | path exists) {
        cd $cwd
    }
    rm -f $tmp
}

def --env mkcd [dir: path] {
    mkdir $dir
    cd $dir
}

alias psd_c = ^psd_convert.sh
alias psd_j = ^psd_jpeg.sh
alias jfif_j = ^jfif_jpeg.sh
alias compress_v = ^compress_video.sh
alias ok = ^mkto.sh

alias l = ^lobster
alias yt = ^mov-cli -s youtube.yt-dlp
alias ytd = ^mov-cli -s youtube.yt-dlp -d

const video = '(?i)\.(mp4|mkv|webm|mov|avi)$'
const media = '(?i)\.(mp4|mkv|webm|mov|avi|jpg|jpeg|png)$'

def files-in [dir: path] {
    ls --full-paths ($dir | path expand)
    | where type != dir
    | get name
}


def openall [dir: path = "."] {
    for f in (files-in $dir) { ^setsid -f xdg-open $f o+e>| ignore }
}

def openvids [dir: path = "."] {
    for f in (files-in $dir | where $it =~ $video) { ^setsid -f mpv $f o+e>| ignore }
}

def openmedia [dir: path = "."] {
    for f in (files-in $dir | where $it =~ $media) {
        ^setsid -f mpv --image-display-duration=inf $f o+e>| ignore
    }
}
