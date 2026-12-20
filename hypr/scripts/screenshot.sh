#!/usr/bin/env bash
# Скриншот области: slurp → grim → satty.
#   Print                    — интерактивный выбор области
#   screenshot.sh "0,0 300x200" — снимок заданной геометрии (для тестов/скриптов)
#
# Результат сразу сохраняется в ~/Изображения/Screenshots и копируется
# в буфер обмена. satty открывается для аннотаций: Enter — скопировать
# исправленный вариант и выйти, Esc — оставить снимок как есть.
set -euo pipefail

pictures="${XDG_PICTURES_DIR:-$HOME/Изображения}"
dir="$pictures/Screenshots"
mkdir -p "$dir"

# Уникальное имя с точностью до секунды
stamp="$(date +%Y-%m-%d_%H-%M-%S)"
file="$dir/$stamp.png"
n=1
while [[ -e "$file" ]]; do
    file="$dir/${stamp}_$n.png"
    ((n++))
done

geometry="${1:-}"
if [[ -z "$geometry" ]]; then
    geometry="$(slurp)" || exit 0
fi

grim -g "$geometry" "$file"
wl-copy --type image/png < "$file"

notify-send -a "Скриншот" "Скриншот сохранён" "$(basename "$file")" 2>/dev/null || true

# Правки по желанию; при Enter — копирование и сохранение результата
exec satty \
    --filename "$file" \
    --output-filename "$file" \
    --copy-command wl-copy \
    --actions-on-enter save-to-clipboard \
    --save-after-copy \
    --early-exit copy
