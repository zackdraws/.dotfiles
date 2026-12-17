# Glossary

- [.dotfiles](#dotfiles)
- [.config](#config)
- [1. Set up - Terminal](#1-set-up---terminal)
    - [Recommended Terminals](#recommended-terminals)
  - [1.2.1 git](#121-git)
  - [1.2.1 git installation](#121-git-installation)
  - [1.2.2 logging in with your credentials (gh)](#122-logging-in-with-your-credentials-gh)
  - [1.2.3 configure credentials](#123-configure-credentials)
- [1.2.4 - adding changes with git to the repository](#124---adding-changes-with-git-to-the-repository)
    - [Additional Terminal plug-ins and programs](#additional-terminal-plug-ins-and-programs)
    - [1.3 - File folders](#13---file-folders)
- [2. The Editor](#2-the-editor)
  - [- the editor is used to edit files from the terminal.](#--the-editor-is-used-to-edit-files-from-the-terminal)
    - [For more information](#for-more-information)
    - [Org Files](#org-files)
    - [Markdown Files](#markdown-files)
  - [2. .Configure](#2-configure)
    - [#!](#)
    - [bash](#bash)
    - [beets](#beets)
    - [Clip Studio Paint](#clip-studio-paint)
    - [2.1 Emacs](#21-emacs)
  - [2. -- linking](#2----linking)
  - [Emacs: Configuring Agenda](#emacs-configuring-agenda)
    - [fish](#fish)
    - [fonts -](#fonts--)
    - [ghostty (linux + mac)](#ghostty-linux-mac)
    - [hypr (linux)](#hypr-linux)
    - [kitty (linux + mac)](#kitty-linux-mac)
    - [komorebi (pc)](#komorebi-pc)
    - [marp (pptx)](#marp-pptx)
    - [mintty (pc)](#mintty-pc)
    - [nixos (linux)](#nixos-linux)
    - [oh-my-posh](#oh-my-posh)
    - [ps](#ps)
    - [ps1](#ps1)
    - [Storyboard Pro](#storyboard-pro)
    - [systemd](#systemd)
    - [- TMUX](#--tmux)
    - [Toonboom Harmony](#toonboom-harmony)
    - [tvp](#tvp)
    - [waybar](#waybar)
    - [wezterm](#wezterm)
    - [yazi](#yazi)
    - [whkdrc](#whkdrc)
  - [Editing](#editing)
    - [Editing Text](#editing-text)
      - [Clean - up blank lines](#clean---up-blank-lines)
- [3. Files](#3-files)
    - [3.1  linking files using symlinkl](#31-linking-files-using-symlinkl)
    - [3.1.2 Linking files (windows)](#312-linking-files-windows)
    - [3.1.3 File Removal](#313-file-removal)
- [3.3.1.Scripts -](#331scripts--)
  - [3.4.1   scripts are held in /usr/local/bin](#341-scripts-are-held-in-usrlocalbin)
  - [3.4.2   Allow scrtipts](#342-allow-scrtipts)
  - [3.5     Shell - for command history and command line editing - is within the terminal](#35-shell---for-command-history-and-command-line-editing---is-within-the-terminal)
  - [3.6 - Files: Navigating terminal -](#36---files-navigating-terminal--)
- [6. Work - tools for work](#6-work---tools-for-work)
- [6.1 Programs](#61-programs)
  - [Photoshop](#photoshop)
  - [Clip Studio Paint -](#clip-studio-paint--)
  - [TVPaint](#tvpaint)
  - [Storyboard Pro](#storyboard-pro-1)
  - [Toonboom Harmony](#toonboom-harmony-1)
- [6.1.2 Time Tracking](#612-time-tracking)
  - [Excel](#excel)
  - [Manictime](#manictime)
  - [6.3 Compositing/Editing](#63-compositingediting)
  - [Premiere](#premiere)
  - [Blender](#blender)
  - [After Effects](#after-effects)
- [6.3.2 Sound](#632-sound)
  - [Audacity](#audacity)
  - [Adobe Audition](#adobe-audition)
- [6.3 Publishing/Posting](#63-publishingposting)
- [6.2 Reviewing](#62-reviewing)
  - [- mpv](#--mpv)
  - [- ffmpeg](#--ffmpeg)
  - [- play files from the terminal in a folder](#--play-files-from-the-terminal-in-a-folder)
- [6.2.1 - Reviewing - MPV](#621---reviewing---mpv)
- [8. Docs](#8-docs)
    - [For PDFS](#for-pdfs)
    - [For DocX](#for-docx)
- [9. Locations](#9-locations)
  - [Photoshop config locations](#photoshop-config-locations)
    - [-Force config location](#-force-config-location)
  - [Screen Recordings](#screen-recordings)
  - [Summary](#summary)
- [10. Github](#10-github)
- [Setting up repeating tasks](#setting-up-repeating-tasks)
- [8. Connecting Hard-drives -](#8-connecting-hard-drives--)
  - [Hard Drives (linux)](#hard-drives-linux)
- [9. Searching](#9-searching)
  - [Searching for files](#searching-for-files)
    - [Linux](#linux)
      - [Rofi is in linux for searching for files](#rofi-is-in-linux-for-searching-for-files)
- [10. Hardware](#10-hardware)
  - [BIOS -](#bios--)
    - [BIOS - MBR, GPT, EUFI](#bios---mbr-gpt-eufi)
  - [Audio fix (linux)](#audio-fix-linux)
  - [15 Personalization](#15-personalization)
    - [15.1 Desktop config](#151-desktop-config)
  - [12. Navigating - Clipboard, searching and moving](#12-navigating---clipboard-searching-and-moving)
    - [Clipboard](#clipboard)
    - [Write/Paste](#writepaste)
    - [Move](#move)
    - [Search](#search)
    - [View/Watch](#viewwatch)
      - [Videos](#videos)
        - [ffmpeg](#ffmpeg)
      - [files](#files)
        - [File clients](#file-clients)
        - [browsing](#browsing)
      - [misc](#misc)
        - [Pastel](#pastel)
    - [oh-my-posh](#oh-my-posh-1)
      - [oh-my-posh in bash](#oh-my-posh-in-bash)
      - [oh my posh](#oh-my-posh-2)
- [Windows startup helpers](#windows-startup-helpers)
    - [Mutt mail categories](#mutt-mail-categories)
    - [FFmpeg screen recording shortcut](#ffmpeg-screen-recording-shortcut)
      - [Script](#script)
      - [Explanation](#explanation)
        - [Audio](#audio)
    - [Rebuild screen recording setup](#rebuild-screen-recording-setup)
- [Using the Terminal-](#using-the-terminal-)
  - [Post-processing](#post-processing)
      - [ffmpeg - use ffmpeg to quickly convert file smaller](#ffmpeg---use-ffmpeg-to-quickly-convert-file-smaller)
- [4.1.1 - Docker](#411---docker)
    - [What is Docker?](#what-is-docker)
    - [Docker Containers -](#docker-containers--)
- [Docker - Building using compose files](#docker---building-using-compose-files)
  - [Syncthing](#syncthing)
  - [copyparty](#copyparty)
  - [beets](#beets-1)
  - [navidrome](#navidrome)
    - [glance https://github.com/glanceapp/glance](#glance-httpsgithubcomglanceappglance)
- [SSH](#ssh)
  - [Linux SSH -](#linux-ssh--)
    - [tailscale](#tailscale)
  - [Windows SSH](#windows-ssh)
  - [Windows sshfs](#windows-sshfs)
- [Display -](#display--)
  - [Tablet -](#tablet--)
  - [Driver for Cintiq](#driver-for-cintiq)
# .dotfiles

-  the purpose of these .dotfiles is to:
   - configure settings.
   - sync and back up settings.

# .config

The config in .config are config files for software.
Most .config files are found in the home directory .config file.
* make sure config files are not hidden

# 1. Set up - Terminal

To configure .dotfiles first decide on what terminal to use-

### Recommended Terminals

- mingw64 UCRT64 terminal (windows)
- windows terminal (windows)
- fooT terminal (linux)
- kitty (mac/linux)

## 1.2.1 git

git is for version control for your files

## 1.2.1 git installation

[git notes](/notes/terminal-notes/git.org)

- mingw64 UCRT64: 'pacman -S mingw-w64-x86_64-git' (in the terminal)
- Windows: 	  'winget install --id Git.Git -e --source winget'
- Linux:  	  '/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)'
- Mac:		  'brew install git' (in terminal with homebrew installed)

## 1.2.2 logging in with your credentials (gh)

- git cli is used for authorizing your log in and signing into your account

[https://cli.github.com/](link)

## 1.2.3 configure credentials

- set your username git config --global user.name "Your Name" "youreemail@example.com"



```
git clone https://github.com/zackdraws/.dotfiles.git 
```
-   clones files in home directory

# 1.2.4 - adding changes with git to the repository

Adding changes: 
```
cd ~/.dotfiles/; git add <file changed>; git commit -m "message"; git push (this publishes changes)

```
Recieving changes: 

```
git pull or git fetch
```

### Additional Terminal plug-ins and programs

- fzf -        helps to look through all the files
- ncdu -       disk utility - look at your disk
- btop -       look at your settings
- zoxide -     search for anything and snap to it in the terminal
- pastel -     helps to pick out colors from the terminal
- ffmpeg -     use for mp4 editing use this in terminal to export avi files to mp4

### 1.3 - File folders 

- set up common folders in your computer for your files to stay organized

use ~ to point to the home directory

- ~/.dotfiles
- config files (c/msys32/home/USER/.dotfiles if you install it in msys32
  - c:/users/USERNAME/.dotfiles if installed in windows terminal)
- ~/ok/ - notes - I use a folder marked 'ok' for notes
- ~/.notes - .notes - more notes that are synced to a .notes folder
- ~/ref - this is where my reference folders are
- ~/music - music files 
- ~/Videos - video files
- ~/2026/ - files for 2026

# 2. The Editor 

## - the editor is used to edit files from the terminal.
### For more information
-- install emacs 'pacman -S mingw-w64-x86_64-emacs'

`~/.dotfiles/notes/emacs/`

### Org Files
https://emacsdocs.org/
https://orgmode.org/org.html
### Markdown Files

## 2. .Configure

### #! 
- prefixes for scripts
### bash
- config for bash 
### beets
- configuration for beets. Beets handles tagging music
### Clip Studio Paint
- Hotkeys and other settings

### 2.1 Emacs

configuration files for emacs are stored on your computer locally in `~/.emacs.d/init.el`

```
sudo ln -s ~/.dotfiles/.config/.emacs.d/init.el ~/.emacs.d/init.el syncs it 
```

Git - configuration files are stored on git in the repo at this location `~/.dotfiles/.config/emacs/.emacs-pc`

## 2. -- linking

type - git clone http://github.io/zackdraws/.dotfiles/ into your terminal
run  ln -s command to create a synthetic link from the .dotfiles location to the .emacs location file

```
ln -s ~/.dotfiles/.config/emacs/.emacs-pc ~/.emacs.d/init.el
```

now you have a symbolic link between the .dotfile and the init file

## Emacs: Configuring Agenda

make a folder on computer at ~/ok
when you make a .org file inside the folder mark it with a date or set up reminders 
org agenda will organize all of the files inside into an agenda view Hit alt-x org-agenda view 

references: https://arne.me/blog/emacs-from-scratch-part-one-foundations

### fish 

fish is in ~/.config/fish 
fish_history is in .local/share/fish

### fonts - 

### ghostty (linux + mac)

terminal 

### hypr (linux)

hypr is a tiling manager for wayland in Linux.

### kitty (linux + mac)

### komorebi (pc)

komorebi is a tiling manager for Windows it works well with whkdrc to have hotkeys work 

### marp (pptx)

marp is a coding language for making powerpoints

### mintty (pc)

mintty is a terminal with a config file it goes in ucrt64

### nixos (linux)

### oh-my-posh 

oh-my-posh is in ~/.config/oh-my-posh/ and has the themes files there the repo hast to be cloned there

### ps

photoshop scripts

### ps1

powershell scripts

### Storyboard Pro

### systemd

### - TMUX

tmux needs to be configured these are links to get started. Tmux us used as a teminal multiplexer to have tabs and window panes in the terminal and to save your sessions and also to connect to a session.

tmux resurrect files are in ~/.local/share/tmux/

- terminal multiplexer
    - https://github.com/omerxx/dotfiles 
    - https://github.com/tmux-plugins/tpm
    - https://github.com/omerxx/tmux-sessionx
    - https://github.com/tmux/tmux/wiki/Getting-Started
    - https://github.com/omerxx/go-blocksite

- ~/.tmux.conf is where the tmux file is that then sources the file from ~/.dotfiles/.config/tmux/tmux-pc.conf

### Toonboom Harmony

### tvp

### waybar

### wezterm

### yazi

### whkdrc

windows hotkey manager
makes it possible to do keyboard shortcuts

## Editing 

### Editing Text

#### Clean - up blank lines

- remove all the blank lines in a file	
   M-x flush-lines RET ^$ RET
   M-x flush-lines RET ^[[:space:]]*$ RET

# 3. Files

### 3.1  linking files using symlinkl

*ln* Linking files (linux or ucrt64)

```
sudo ln -s /home/name/.dotfiles/file /usr/local/bin/ (for shell files)
```

(creates a symlink)
(symlinks are synthetic links between two files 
(when you update from .dotfiles it then updates the file in the usr local bin.)

### 3.1.2 Linking files (windows)

to link files from wsl to windows use

```
sudo ln -f //wsl.localhost/Ubuntu/home/zack/Music/ /e/Music
cd //wsl.localhost/Ubuntu/home/zack/Music/ /e/Music
```
### 3.1.3 File Removal

**rm (remove) except for**

```
find . -maxdepth 1 -type f ! -name "*.mkv" ! -name "*.mp4" ! -name "*.tar" ! -name "*.avi"  -delete
```

# 3.3.1.Scripts - 

## 3.4.1   scripts are held in /usr/local/bin
```
cd - /usr/local/bin/ (changes the directory to usr/local/bin)
```
## 3.4.2   Allow scrtipts

in order to run scripts the permissions need to be changed run 

```
chmod +x file (this makes the sh follow usable)
```

## 3.5     Shell - for command history and command line editing - is within the terminal
        Fish - for syntax highlights and autosuggestions and themes

WINDOWS -  

WSL ->  
```
sudo ln -s //wsl.localhost/Ubuntu/home/zack/.dotfiles/sh/p 1/cnvheic2j.ps1 c/users/user/Documents/WindowsPowerShell/Scripts/cnvheic2j.ps1
```

## 3.6 - Files: Navigating terminal -

Yazi - look through files in terminal. 

- ~/.config/yazi/yazi.toml
- or c/users/zacha/Appdata/Roaming/yazi/config/yazi.toml

Key bindings:
- [ - Switch to the previous tab
- ] - Switch to the next tab
- 1 to 9 - Switch directly to the N-th tab (e.g., 1 for the first tab, 2 for the second)
- { - Swap the current tab with the previous tab
- } - Swap the current tab with the next tab

Broot - look through files in terminal

Zoxide - quick search for files

FZF - is a fuzzy finder if you are in the directory use fzf to find your files

# 6. Work - tools for work

# 6.1 Programs

## Photoshop

Photoshop is what I use for most painting.

- My brushes actions and scripts are in the folder marked ps ~/.dotfiles/ps
- Photoshop Actions
- Photoshop Brushes - folder is because most of the brushes I use are not made by me.
- Photoshop Scripts

## Clip Studio Paint -

## TVPaint

- this folder holds my hotkeys, brushes, and home configuration.
  [tvpaint](/notes/terminal-notes/git.org)

## Storyboard Pro


## Toonboom Harmony


# 6.1.2 Time Tracking

## Excel

## Manictime 

Manictime as well can be used for extreme time logging.

## 6.3 Compositing/Editing

## Premiere

For editing reels and animation scenes.

## Blender

For editing reels and animation scenes, it's similar to Premiere, most things can be done in Blender but they just require a bit more research and time.

## After Effects

# 6.3.2 Sound

## Audacity

## Adobe Audition

# 6.3 Publishing/Posting

# 6.2 Reviewing

## - mpv

use for watching videos

## - ffmpeg

use for editing, converting and trimming videos

use this in terminal to export avi files to mp4 

```
ffmpeg -i filepath.avi filename.mp4
```

** to export to convert to mp4 file

```
ffmpeg -i input.avi -r 24 output.mp4
```

## - play files from the terminal in a folder

either by mpv [file name] or if you aren't certain of the file name

```
find . -type f \( -name "*.mp4" -o -name "*.mkv" \) -print0 | xargs -0 mpv
```

or 

```
find . -type f -iname "*TEXT*" -print0 | xargs -0 mpv
```

that plays all of the files in order 

# 6.2.1 - Reviewing - MPV

- for playing videos using MPV.

videos can be played from the terminal by typing

```
mpv 'file location'
```

if you are playing from the terminal you use 'export DISPLAY=:0 mpv 'file expression''

```
export DISPLAY=:0
mpv --volume-max=350 -fs video.mp4
```

# 8. Docs

### For PDFS

- Adobe Acrobat
  - Zathura - https://github.com/pwmt/zathura.git 
  - Sioyek - fast pdf viewer https://github.com/ahrm/sioyek
  - Mozilla FIrefox - pdf/web browser

### For DocX

- Word
- OpenDocs
- Drive      

# 9. Locations 
** - Where files can usually be found**

## Photoshop config locations

```powershell
$photoshopConfigDir = "$env:APPDATA\Adobe\Adobe Photoshop <version>\Adobe Photoshop <version> Settings"
New-Item -ItemType SymbolicLink -Path $photoshopConfigDir -Target "$dotfilesDir\photoshop\Settings" -Force
$photoshopPresetsDir = "$env:APPDATA\Adobe\Adobe Photoshop <version>\Presets"
New-Item -ItemType SymbolicLink -Path $photoshopPresetsDir -Target "$dotfilesDir\photoshop\Presets" TVPaint
```

### -Force config location

```powershell
$tvpaintConfigDir = "$env:APPDATA\TVPaint Animation"
New-Item -ItemType SymbolicLink -Path $tvpaintConfigDir -Target "$dotfilesDir\tvpaint\Animation" -Force
```

## Screen Recordings 

- **Windows ** if you are on windows use Win+G to set the location 
- I set mine to **c/P/Captures** 
- * (the alternative - win-G doesn't always work and sometimes requires xbox game bar isn't installed.)


## Summary

- **Photoshop and TVPaint Configuration Files** are usually located in the `AppData` folder (Roaming or Local)
- **Symlinks** allow you to point these configuration files to their expected locations, making it easy to synchronize settings across multiple machines.

# 10. Github

run git init in an empty repository
this command initializes empty git 

```
git config --global user.email ""
git config --global user.name ""
git add  
git commit - m "first commit"
```

[https://supersimpledev.github.io/references/git-github-reference.pdf](git-github-reference)

# Setting up repeating tasks
	systemd in linux makes repeating tasks possible

run this for example to run a repeat of restart network manager service
```
- sudo nano /etc/systemd/system/restart-networkmanager.service
- sudo nano /etc/systemd/system/restart-networkmanager.
  systemctl enable --now cronie.service
``` 
# 8. Connecting Hard-drives - 

## Hard Drives (linux)

in linux you have to use mount the mount command  
which is silly you can't just plug in a flash drive and have it be readable unless if you were to install a file explorer like nautilus or something from gnome.
to load a flash drive from the terminal

```
run lsblk 
sudo mount /dev/sdb1 /run/media/ok/where you want that file to go
```

# 9. Searching

## Searching for files

### Linux

#### Rofi is in linux for searching for files

rofi is for searching for files in arch
to config rofi -dump-config > ~/.config/rofi/config.rasi

```
mkdir -p ~/.config/rofi
```

alternative to rofi is wofi - 

# 10. Hardware

## BIOS - 

- **Summary** The BIOS is like what the computer boots into so if you have to change the more serious settings you do so through the bios which can be accessed usually by pressing F2 or F8 or Del (depends on BIOS)
- ** Location** The BIOS is on the motherboard 
- in case of system failure on PC you have to access the BIOS usually or update the BIOS.
- keep files that are especially backed up on your C:/ drive that way if there is a system failure you can wipe the drive and just back it up and re-install windows

### BIOS - MBR, GPT, EUFI

- If your computer is on MBR instead of GPT for the drive you will have to update it in order to change the bios to be in EUFI mode instead of Legacy mode.
- Also to enable Virtualizion ((VTY-x//SVM) you will have to enable that in the BIOS which is useful for loading into virtual desktops to test apps and not worry about the apps changing your files.
- Sometimes when accessing two different apps with similar security settings that conflict using a virtual machine between the two allows them not to interfere with each other.

## Audio fix (linux)

try this if audio is not working

```
systemctl --user restart pipewire wireplumber pipewire-pulse
```

## 15 Personalization
### 15.1 Desktop config

Wallpapers

awww-daemon for wallpapers

[https://codeberg.org/LGFae/awww](awww)

## 12. Navigating - Clipboard, searching and moving

### Clipboard

** to copy to the clipboard

```
cat file.org | to_latex.sh | xclip -selection clipboard
```

or wl-copy < file # for wayland in linux

### Write/Paste

** to write text to a file

```
echo "text" >> filename.org
```

** to write text into file from terminal

```
echo "Your text here" > filename.org
```

** 

```
cat >> filename.org
echo "text"
```

** 

```
cat >> my_notes.org
echo "This is another line in the file."
```

### Move

Moving around

- tab to move down
  - shift tab to move up
    - alt tab - to move along windows
    - alt shift tab - to move along windows in the opposite direction
        - ctrl + k works a lot for searching

### Search

- ctrl + l usually works for searching as well
      - ctrl + g works a lot for entering
      - ctrl + j
      - ctrl + k also usually work a lot for entering along with the enter button itself

### View/Watch

#### Videos

##### ffmpeg

for notes -> `~/.dotfiles/notes/cmd-ffmpeg.org`

#### files 

##### File clients
- Cyberduck - for uploading to Google Drive
- Filezilla - FTP Server 

##### browsing

- yazi `~/.dotfiles/notes/yazi.org`
- ncdu - view disk space
- btop - system manager
- fzf - finds files
  fzf is for fuzzy finding in the terminal. Search inside the directory by typing fzf in the directory that you are in.
- zoxide makes searching easy by typing in z it just goes right to the place

#### misc

##### Pastel

for looking up colors

### oh-my-posh

#### oh-my-posh in bash

for using oh-my-posh in bash

```bash
eval "$(oh-my-posh init bash --config ~/jandedobbeleer.omp.json)"
```

add this in to either ~/.bashrc or ~/.profile or ~/.bash_profile
then reload using exec bash 

or

```bash
eval "$(oh-my-posh init bash)"
```

#### oh my posh

```powershell
oh-my-posh init pwsh --config "$env:C:\Posh\THemes\bubbles.omp.json"
(@(& 'C:/Users/zacha/scoop/apps/oh-my-posh/current/oh-my-posh.exe' init pwsh --config='C:\Posh\THemes\bubbles.omp.json' --print) -join "`n") | Invoke-Expression
```



# Windows startup helpers

- Komorebi startup is handled by `~/.dotfiles/sh/ps1/komorebi-startup.ps1`.
- Install the current-user Startup shortcut:
  `powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\sh\ps1\komorebi-startup.ps1" -Install`
- Remove the Startup shortcut:
  `powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\sh\ps1\komorebi-startup.ps1" -Uninstall`
- The startup script uses `~/.dotfiles/.config/komorebi/komorebi.json`, `~/.dotfiles/.config/komorebi/komorebi.bar.json`, and `~/.dotfiles/.config/whkdrc`.

### Mutt mail categories

- Mutt config is in `~/.dotfiles/.config/mutt/`.
- The setup script links it to both `~/.config/mutt/muttrc` and `~/.mutt/muttrc`.
- `muttrc` sources `categories.muttrc`.
- Categories are Maildir folders under `~/Mail`.
- Default categories: `Inbox`, `Action`, `Projects`, `Finance`, `Receipts`, `Art`, `Family`, `Newsletters`, `Archive`, `Sent`, `Drafts`, `Trash`.
- Use `g` shortcuts to open categories: `gi` Inbox, `ga` Action, `gp` Projects, `gf` Finance, `gr` Receipts, `gt` Art, `gy` Family, `gn` Newsletters, `gx` Archive.
- Use comma shortcuts to move mail: `,a` Action, `,p` Projects, `,f` Finance, `,r` Receipts, `,t` Art, `,y` Family, `,n` Newsletters, `,x` Archive.

### FFmpeg screen recording shortcut

#### Script

- Windows screen recording script: `~/.dotfiles/sh/ps1/ffmpeg-screen-record.ps1`.
- Terminal wrapper: `~/.dotfiles/sh/run/ffmpeg-record`.
- Windows hotkey: `Super + Alt + J` in `~/.dotfiles/.config/whkdrc`.

#### Explanation
- The Windows hotkey switches Komorebi to workspace 1 on all monitors, then captures the primary monitor's exact screen rectangle.
- Recordings save as timestamped `.mp4` files in the current user's Videos folder, using the date and time the recording started.
- Run the Windows script or press the hotkey once to start recording; run it or press the hotkey again to stop and save.

- Manual commands: `powershell.exe -NoProfile -ExecutionPolicy Bypass -File ~/.dotfiles/sh/ps1/ffmpeg-screen-record.ps1`, with optional `-Start`, `-Stop`, `-Status`, `-Workspace 1`, `-ScreenIndex 1`, etc.

##### Audio 
- Windows audio records through FFmpeg DirectShow. The script auto-selects an audio input, preferring loopback-style devices such as Stereo Mix when available. Set `SCREEN_RECORD_AUDIO_DEVICE` to force a specific device.

*Similar to*
- Hyprland uses `Super + Alt + J` with `record.sh` for Wayland capture, saves to `~/Videos`, and records audio by default. It prefers the default sink monitor from `pactl` for desktop audio, then falls back.

### Rebuild screen recording setup

Run this from a cloned dotfiles repo to apply the recording shortcut and scripts:

```sh
cd ~/.dotfiles
bash sh/setup/apply-screen-recording.sh
```

The setup script links the whkd and Hyprland recording config, creates `~/Videos`, and puts `ffmpeg-record` and `record.sh` in `~/.local/bin`.

# Using the Terminal-

- run program "$(fzf)" to search and then open in program

## Post-processing

#### ffmpeg - use ffmpeg to quickly convert file smaller

```
ffmpeg -i filepath.avi filename.mp4
```

** to export to convert to mp4 file

```
ffmpeg -i input.avi -r 24 output.mp4
```

-fs limit_size (output)

# 4.1.1 - Docker
### What is Docker?
 - Docker is used to create containers to contain settings for services that are hosted
 - Docker creates the hosted service on a port with settings described and built on a docker compose file
 ###  Building in Docker
 - to build each service run command docker compose up -d inside the folder that holds the docker-compose file. 
 - Docker compose files can be found in ~/.dotfiles/.config/docker/
   - for example syncthings docker file
     - Syncthing Settings are saved in ~/.config/syncthing/
       the xml file controls the settings but can also be changed on the web at 0.0.0.0:8384. 
       The docker compose makes it possible to change the files and refresh and restart the configuration 
### Docker Containers - 

| Name       | Port | Description                              |
|------------|------|------------------------------------------|
| Syncthing  | 8384 | Syncing                                  |
| Copyparty  | 3923 | Hosting all of my files and servers      |
| Immich     | —    | Sync photos                               |
| Beets      | 8337 | Music management and tagging             |
| Glance     | 8080 | Hosting a launch page                    |
| Jellyfin   | 8096 | Library server for media                 |
| Kavita     | 5000 | Library server for books                 |
| Navidrome  | 4533 | Library server for music                 |
| Papra      | 1221 | Notes                                     |
| Gitea      | —    | Git hosting                               |
| FreshRSS   | —    | RSS reader                                |

# Docker - Building using compose files
   - to run a server you must install docker
   - after installing docker go to containers
   - open the terminal
   - cd into the ~/.dotfiles/.config/docker/syncthing/docker-config.yaml
-   run
   ''
   docker run up -d 
   ''
-
## Syncthing
 - syncthing file is located at
   [[~/.dotfiles/.config/docker/syncthing/docker-config.yaml
   this will install syncthing along with the folders
   - connect another computer to sync files
## copyparty
   - makes a server for your files
   - for sharing files start a cloudflare quicktunnel
   - download cloudflared
   - run
   '' cloudflared tunnel --url http://127.0.0.1:3923''
   - more infor here https://github.com/9001/copyparty#at-home
## beets
   - beets is for tagging songs using python if you have albums or cds
   that need to be corrected beets works well for that.
## [navidrome](https://www.navidrome.org/docs/)
   - For host a music server and 
organizing your music use Navidrome
### glance https://github.com/glanceapp/glance
    - for making a homepage that shows RSS feeds, youtube and so on.
    gittea - https://docs.gitea.com/
# SSH

SSH is a secure terminal you can access from other computers

## Linux SSH -

```  sudo pacman -S openssh
	sudo systemctl start sshd
	sudo systemctl enable sshd
	sudo ufw allow 22/tcp
```

### tailscale
tailscale allows a ip address for the open ssh
install -
``` sudo pacman -S tailscale
enabling
sudo systemctl enable --now tailscaled
starting
sudo tailscale up 
```

## Windows SSH

## Windows sshfs 
sshfs is to host the file storage  copyparty also works
-https://github.com/winfsp/sshfs-win

# Display -

## Tablet -

install the latest driver here
https://www.wacom.com/en-us/support/product-support/drivers?_gl=1*149rhzs*_ga*MzcyNjU4MTQ5LjE3Nzc5MTcxODc.*_ga_5XHN22BY8E*czE3Nzc5MTcxODYkbzEkZzAkdDE3Nzc5MTcxODYkajYwJGwwJGgyNTUwODUwOTE.
## Driver for Cintiq

for cintiq 22HD (older model use WacomTablet_6.4.10-3.exe

https://developer-support.wacom.com/hc/en-us/articles/9354461938711-Silent-installation-or-uninstallation-of-tablet-and-video-drivers

- https://cdn.wacom.com/u/productsupport/drivers/win/professional/WacomTablet_6.4.10-3.exe

WacomTablet_6.4.10-3.exe
for displaying videos typing in DISPLAY=:0 and the command and it will display on the monitor


