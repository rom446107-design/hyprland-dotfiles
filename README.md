<p align="center">
    <img src=".github/bar.png" alt="Waybar" width="640"/><br/>
    <img src=".github/rofi.png" alt="Rofi" width="320"/>
    <img src=".github/keybinds.png" alt="Окно хоткеев" width="320"/>
</p>

<p align="center">
    <img src=".github/powermenu.png" alt="Меню питания" width="505"/>
</p>

<p align="center">
    <img src=".github/desktop.png" alt="Рабочий стол" width="640"/>
</p>

# hyprland-dotfiles

Hyprland + Rofi + Waybar на CachyOS, ноутбук 1366×768.
Палитра: фон `#181818`, текст `#e6e6e6`, акцент `#9a9a9a` — одна на все компоненты.

| Компонент  | Файл | Что внутри |
|------------|------|------------|
| Hyprland   | `hypr/hyprland.lua` | конфиг на Lua: мониторы, бинды, воркспейсы, анимации, blur |
| Rofi       | `rofi/config.rasi`, `rofi/themes/graphite*.rasi` | лаунчер, обои, эмодзи, Wi-Fi, хоткеи, питание — без строки поиска |
| Waybar     | `waybar/config.jsonc`, `waybar/style.css` | воркспейсы, плеер с обложкой, часы, звук, сеть, батарея |
| Dunst      | `dunst/dunstrc` | уведомления в палитре graphite |
| Kitty      | `kitty/kitty.conf` | терминал: прозрачность 0.88, cursor trail |
| Foot       | `foot/foot.ini` | запасной терминал |
| Polybar    | `polybar/config.ini` | X11-бар (для bspwm) |
| sptlrx     | `sptlrx/config.yaml` | текст песен Spotify по MPRIS |
| Xresources | `Xresources` | DPI/шрифт для X11 |
| Установка  | `install.sh` | симлинки `~/.config/{hypr,rofi,foot,waybar,kitty,polybar,sptlrx,dunst}` |

## Хоткеи

| Клавиши | Действие |
|---------|----------|
| `Super + D` | приложения (rofi) |
| `Super + Shift + C` | Chromium |
| `Super + Shift + T` | Telegram |
| `Super + Shift + W` | обои (с превью) |
| `Super + .` | эмодзи в буфер |
| `Super + Shift + N` | Wi-Fi (или клик по иконке сети в waybar) |
| `Super + Shift + L` | текст песен (sptlrx) |
| `Super + Shift + P` | питание |
| `Super + Shift + /` | окно со всеми хоткеями |
| `Print` | скриншот области → `~/Изображения/Screenshots`, буфер, satty |

## Установка

```bash
git clone https://github.com/rom446107-design/hyprland-dotfiles.git
cd hyprland-dotfiles
./install.sh
```

Существующие конфиги сохраняются как `~/.config/<name>.bak.<время>`. Затем перезапустить Hyprland.

## Зависимости

`hyprland` `waybar` `rofi` `dunst` `swaybg` `kitty` `grim` `slurp` `satty` `nmcli` `playerctl` `brightnessctl` `pavucontrol` `power-profiles-daemon` `wl-copy` (X11 — `xclip`) `sptlrx` `polybar` (опционально)

## Заметки

- Палитра задаётся в `rofi/themes/graphite.rasi`, `waybar/style.css`, `kitty/kitty.conf`, `dunst/dunstrc`, `sptlrx/config.yaml` и `hypr/hyprland.lua` (рамки окон).
- Обои: последний выбор хранится в `~/.local/state/rofi-wallpaper` и восстанавливается при входе.
- Окно хоткеев читает `hyprctl binds -j` на лету; описания — таблица `DESC` в `rofi/scripts/keybinds.sh`.
- Обложка трека в Waybar: `waybar/scripts/album-art.sh` кэширует `mpris:artUrl` в `~/.cache/waybar-album-art/`.
- Лирика в «эстетик»-режиме: `~/.local/bin/lyrics` (вне репозитория) + правило `lyrics-float` в `hypr/hyprland.lua`.

## Лицензия

MIT — [LICENSE](./LICENSE).
