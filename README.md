# Анализ логов веб-сервера на Bash

Скрипт анализирует файл `access.log` и сохраняет результаты в `report.txt`. Для подсчета общего числа запросов, уникальных IP-адресов, количества запросов по HTTP-методам и определения самого популярного URL используется `awk`.

## Запуск

В Linux, macOS или Git Bash откройте каталог проекта и выполните:

```bash
chmod +x analyze_logs.sh
./analyze_logs.sh
cat report.txt
```

## Результат

- Всего запросов: 6
- Уникальных IP-адресов: 4
- Методы: 5 GET, 1 POST
- Самый популярный URL: `/index.html` (3 запроса)

## Подтверждение выполнения

Скрипт успешно выполнен в среде Ubuntu с помощью GitHub Actions. Команда `git diff --exit-code -- report.txt` подтвердила, что сгенерированный отчет совпадает с файлом в репозитории.

- [Журнал успешной проверки](https://github.com/aendrish/bash-log-analysis/actions/runs/51643834386/job/159632810432)
- [Скриншот реального запуска](screenshot.png)

![Вывод Bash в GitHub Actions](screenshot.png)
