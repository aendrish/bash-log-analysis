#!/bin/bash

# Исходный лог и файл отчета
log_file="access.log"
report_file="report.txt"

if [ ! -f "$log_file" ]; then
    echo "Ошибка: файл $log_file не найден" >&2
    exit 1
fi

# Общее количество запросов
total_requests=$(awk 'END {print NR}' "$log_file")

# Количество уникальных IP-адресов (первое поле)
unique_ips=$(awk '!ips[$1]++ {count++} END {print count + 0}' "$log_file")

# Количество запросов по методам (шестое поле без кавычки)
methods=$(awk '{
    method = $6
    gsub(/"/, "", method)
    count[method]++
} END {
    for (method in count) print count[method], method
}' "$log_file" | sort -k1,1nr -k2,2)

# Самый популярный URL (седьмое поле)
popular_url=$(awk '{count[$7]++} END {
    max = 0
    for (url in count) {
        if (count[url] > max || (count[url] == max && url < top_url)) {
            max = count[url]
            top_url = url
        }
    }
    if (max > 0) print max, top_url
}' "$log_file")

# Запись результатов в отчет
{
    echo "Отчет о логе веб-сервера"
    echo "========================"
    echo "Общее количество запросов: $total_requests"
    echo "Количество уникальных IP-адресов: $unique_ips"
    echo
    echo "Количество запросов по методам:"
    echo "$methods"
    echo
    echo "Самый популярный URL: $popular_url"
} > "$report_file"

echo "Отчет сохранен в файл $report_file"
