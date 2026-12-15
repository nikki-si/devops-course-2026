# Практические работы № 5–7

- **SSH и UFW:** [вход по ключу и эффективные настройки](isolated-ssh.txt), [отказ в доступе для root и без ключа](isolated-ssh-rejected.txt), [аудит с кодами 0, 1, 0](isolated-audit.txt).
- **Nginx и rsync:** [проверка конфигурации и прав ключа](isolated-nginx-setup.txt), [пробный и фактический деплой, HTTP 301, 200 и 404](isolated-rsync.txt), [ошибка 403 и восстановление прав](isolated-permissions.txt). [Слитый Pull Request № 3](https://github.com/nikki-si/devops-course-2026/pull/3).
- **Flask и PostgreSQL:** [готовность базы и сохранение счётчика](isolated-app-postgres.txt), [диагностика 502 и восстановление](isolated-app-diagnostic.txt). [Слитый Pull Request № 4](https://github.com/nikki-si/devops-course-2026/pull/4).

Подтверждения получены на изолированном стенде Ubuntu 24.04 и в Docker Desktop. Для HTTPS-проверок локальное сопоставление имени задано в curl, без изменения системного файла hosts. Конфигурация целевой виртуальной машины описана в [docs/server-setup.md](../../docs/server-setup.md).

[Контрольная работа № 2, вариант 4](https://github.com/nikki-si/devops-kr2/pull/1).
