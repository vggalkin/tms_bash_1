#!/bin/bash

echo "Введите строку:"
read string

echo "Введите порядковые номера символов для удаления (через пробел):"
read positions

length=${#string}
all_positions=$(seq 1 $length)

keep_positions=""
for pos in $all_positions; do
    should_keep=true
    for del_pos in $positions; do
        if [ "$pos" -eq "$del_pos" ]; then
            should_keep=false
            break
        fi
    done
    if $should_keep; then
        keep_positions="$keep_positions $pos"
    fi
done

field_list=$(echo $keep_positions | tr ' ' ',')

result=$(echo "$string" | cut -c "$field_list")

echo "Исходная строка: $string"
echo "Результат: $result"
