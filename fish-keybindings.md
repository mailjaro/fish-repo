# 🐬 Fish, fzf, key bindings and more

![alt text](images/fzf.png)

This summarizes the current key bindings in **Fish shell**, including integrations with the **atuin** and **fzf** tools. Also som fish aliases are included. 

---

## 🔎 FZF Bindings

| Key Combination | Action                                                |
| --------------- | ----------------------------------------------------- |
| `Ctrl + T`      | Select file from `fzf`, insert at cursor              |
| `Alt + C`       | Select directory with `fd` + `fzf`, `cd` into it      |
| `Ctrl + F`      | `fzf` with preview using `bat`, insert selected file  |
| `Ctrl + G`      | `glow (fd -e md \| fzf)` , glows fuzzy found md files |
| `Alt + E`       | `zoxide/fzd`                                          |

---

## 🐠 Fish Shell Spesific Bindings

| Key Combination       | Action                                 |
| --------------------- | -------------------------------------- |
| `Alt + →`             | `nextd` (next directory)               |
| `Alt + ←`             | `prevd` (previous directory)           |
| `Alt + E` / `Alt + V` | Edit command buffer in editor          |
| `Alt + S`             | Prepend `sudo`/`doas`/`please`         |
| `F1` / `Alt + H`      | cmd + F1: Open man page for cmd        |
| `Alt + P`             | Paginate output                        |
| `Alt + L`             | `ls .`                                 |
| `Alt + O`             | Preview current file (with **less**)   |
| `Alt + W`             | What is current token                  |
| `Tab`                 | Autocomplete (procs/cmds/files)        |
| `Shift + Tab`         | Complete and search (procs/cmds/files) |
| `Alt + Enter`         | Expand abbreviation & insert newline   |
| `Alt + .`             | History token search backward          |
| `Ctrl + Y`            | Yank (paste last cut text)             |
| `Alt + Y`             | Yank-pop                               |
| `Alt + #`             | Toggle comment for current line        |
| cmd `- tab`           | show short list of options             |
| cmd `- tab tab`       | show all options                       |

---

## 🐚 General Shell Bindings

| Key Combination         | Action                 |
| ----------------------- | ---------------------- |
| `Ctrl + Z` / `Ctrl + _` | Undo                   |
| `Esc`                   | Cancel                 |
| `Ctrl + C`              | Cancel current command |
| `Ctrl + D`              | Delete or exit         |

---

## ✂️ Edit Shell Bindings

| Key Combination    | Action                      |
| ------------------ | --------------------------- |
| `Ctrl + Right`     | Move forward by word        |
| `Ctrl + Left`      | Move backward by word       |
| `Ctrl + U`         | Delete to beginning of line |
| `Ctrl + W`         | Delete last path component  |
| `Ctrl + E`         | Move to end of line         |
| `Ctrl + A`         | Move to beginning of line   |
| `Ctrl + K`         | Delete to end of line       |
| `Ctrl + B`         | Move backward one character |
| `Ctrl + L`         | Clear screen                |
| `Alt + Backspace`  | Backward delete word        |
| `Alt + B`          | Move backward word          |
| `Alt + F`          | Move forward word           |
| `Alt + <`          | Beginning of buffer         |
| `Alt + >`          | End of buffer               |

---

## 📜 Atuin Bindings

| Key Combination | Action                                  |
| --------------- | --------------------------------------- |
| `Ctrl + R`      | Launch Atuin history search             |
| `Up Arrow`      | Search history backward                 |
| `Down Arrow`    | Search history forward                  |
| `Ctrl + S`      | Toggle fuzzy-prefix-fulltext search     |
| `Alt + <#>`     | Redo command marked with number # (1-9) |


---

## 👫 Fish aliases (og forkortelser)

| Alias   | Action                                                  |
| ------- | ------------------------------------------------------- |
| `dh`    | Disk usage in **`.`** one depth down                    |
| `mom`   | `code ~/Documents/Momenton`                             |
| `cmom`  | `cd ~/Documents/Momenton`                               |
| `ebv`   | Åpner Ebook Viewer med fzf epub-fil                     |
| `dv`    | Åpner Document Viewer med fzf pdf-fil                   |
| `codef` | Åpner VScode med fzf katalog                            |
| `p5`    | Top 5 CPU and memory users                              |
| `l`     | `eza -l --group-directories-first --icons=always`       |
| `la`    | `eza -la --group-directories-first --icons=always`      |
| `lx`    | `eza -x --group-directories-first --icons=always`       |
| `lt`    | `eza -T --group-directories-first --icons=always`       |
| `l2`    | `eza -T -L 2 --group-directories-first --icons=always`  |
| `l1`    | `eza -1 --group-directories-first --icons=always`       |
| `lg`    | `eza -l --git --group-directories-first --icons=always` |
| `fzfp`  | `fzf` with preview using `bat`, insert selected file    |
| `glmd`  | `glow (fd -e md \| fzf)` , glows fuzzy found md files   |
| `ztyp`  | `typora (fd -l -e md | fzf) &`                          |
| `zif`   | `zoxide/fzd`                                            |
| `kgr`   | `kitty +kitten hyperlinked_grep`                        |
| `kdiff` | `kitty +kitten diff`                                    |
| `kcat`  | `kitty +kitten icat`                                    |

