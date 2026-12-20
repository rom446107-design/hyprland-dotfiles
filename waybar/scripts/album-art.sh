#!/usr/bin/env bash
# Обложка текущего трека для waybar (модуль image#album-art).
# Печатает путь к локальному файлу обложки; waybar перерисовывает его по interval.
# Работает с file:// (Яндекс Музыка через Chromium) и http(s) (Spotify и т.п.).
set -euo pipefail

cache="${XDG_CACHE_HOME:-$HOME/.cache}/waybar-album-art"
mkdir -p "$cache"
out="$cache/cover"
tmp="$cache/cover.tmp"
last="$cache/url"
empty="$cache/.no-cover"

# image-модуль очищает картинку, когда файл по пути не читается.
# Поэтому «пустое» состояние — это гарантированно несуществующий файл.
rm -f -- "$empty"

status="$(playerctl -p playerctld status 2>/dev/null || true)"
case "$status" in
    Playing|Paused) ;;
    *)
        # Плеер закрыт или остановлен — убираем обложку из бара
        printf '%s\n' "$empty"
        exit 0
        ;;
esac

url="$(playerctl -p playerctld metadata mpris:artUrl 2>/dev/null || true)"
if [[ -z "$url" ]]; then
    # Между треками artUrl может пропасть на мгновение — оставляем прошлую обложку
    if [[ -s "$out" ]]; then
        printf '%s\n' "$out"
    else
        printf '%s\n' "$empty"
    fi
    exit 0
fi

# Обложка не менялась — просто отдаём закэшированный файл
if [[ "$url" == "$(cat "$last" 2>/dev/null || true)" && -s "$out" ]]; then
    printf '%s\n' "$out"
    exit 0
fi

case "$url" in
    file://*)
        src="$(python3 -c 'import sys, urllib.parse; print(urllib.parse.unquote(sys.argv[1]))' "${url#file://}")"
        if [[ ! -f "$src" ]]; then
            [[ -s "$out" ]] && printf '%s\n' "$out" || printf '%s\n' "$empty"
            exit 0
        fi
        if ! cmp -s -- "$src" "$out"; then
            cp -- "$src" "$tmp"
            mv -f -- "$tmp" "$out"
        fi
        ;;
    http://*|https://*)
        if ! curl -fsSL --max-time 8 -- "$url" -o "$tmp"; then
            [[ -s "$out" ]] && printf '%s\n' "$out" || printf '%s\n' "$empty"
            exit 0
        fi
        mv -f -- "$tmp" "$out"
        ;;
    *)
        [[ -s "$out" ]] && printf '%s\n' "$out" || printf '%s\n' "$empty"
        exit 0
        ;;
esac

printf '%s' "$url" > "$last"
printf '%s\n' "$out"
