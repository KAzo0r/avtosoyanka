# AvtoStoyanka
Отдельный учебный проект: панель управления парковкой. Node.js + Vite + PostgreSQL. 24 парковочных места, въезд/выезд, номер машины, журнал, поиск и статистика. Записи сохраняются в таблице sessiyalar базы stoyanka.

## Windows
Запустите Start-AvtoStoyanka.bat. Скрипт использует PostgreSQL runtime, создаёт отдельный кластер на порту 55443, устанавливает зависимости и запускает сервер 3001 и панель 5173. Для PostgreSQL можно указать PG_BIN — путь к папке bin установленного PostgreSQL. При необходимости установите PostgreSQL с https://www.postgresql.org/download/windows/.

## Три терминала
Для уже установленного PostgreSQL создайте базу stoyanka и задайте DATABASE_URL в терминале сервера (например postgresql://postgres:YOUR_PASSWORD@127.0.0.1:5432/stoyanka).
1. cd avto-stoyanka-server → npm install → npm run db → node server.js.
2. cd avto-stoyanka → npm install → npm run dev.
3. psql -h 127.0.0.1 -p 55443 -U postgres -d stoyanka → SELECT * FROM sessiyalar; (при обычной установке используйте свой порт). Локальный пароль только в .local/db-password.txt. Если psql нет, cd avto-stoyanka-server → npm run sql — реальный запрос PostgreSQL.

Панель: http://localhost:5173.

## Demo Day
Выберите P-01, введите условный номер 01A123BC, зарегистрируйте въезд. Покажите занятое место, выполните SELECT * FROM sessiyalar. Остановите сервер Ctrl+C, снова node server.js и обновите страницу. Машина останется на месте. Зарегистрируйте выезд. Демонстрационный тариф 3 000 сум за начатый час. Сервер слушает только loopback, это локальный учебный проект.

Терминал SQL: Open-SQL.bat. Открывает настоящий psql, если установлен, и показывает sessiyalar; иначе выполняет тот же SELECT через Node.js.
