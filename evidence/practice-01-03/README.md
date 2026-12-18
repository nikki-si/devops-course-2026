# Практические работы № 1–3

## Практическая работа № 1

В основной ветке заполнены [about_me.md](../../about_me.md) и [goals.md](../../goals.md). Сведения о репозитории и первые коммиты приведены в [выводе Git](01-setup.txt).

## Практическая работа № 2

- Описание проекта находится в ветке [feature/hobby-project](https://github.com/nikki-si/devops-course-2026/blob/feature/hobby-project/hobby.md). [Граф веток](02-branches.txt).
- Для парной проверки откройте [Pull Request № 2](https://github.com/nikki-si/devops-course-2026/pull/2) и пригласите ревьюера. После комментария обновите ветку и выполните **Squash and merge**.
- В Source Control открыт diff hobby.md, изменения подготовлены и сохранены через интерфейс VS Code. [Коммит с первым этапом проекта](https://github.com/nikki-si/devops-course-2026/commit/0c440dbc9a60d7955e865def037b05039cdc9947).
- [Заметки о Git в VS Code](../../ide_notes.md) и [ответы о SVN](../../svn_comparison.md).

Снимки фактического вывода команд для практик № 2–3 находятся в [папке screenshots](screenshots).

## Практическая работа № 3

1. [Конфликт в README](03-readme-conflict.txt) и [результат слияния](04-readme-resolved.txt).
2. В [графе после merge](05-merge-graph.txt) видны две линии истории и коммит с двумя родителями. В [графе после rebase](06-rebase-graph.txt) два коммита перенесены на актуальную базу. Ветка main приняла их через fast-forward.
3. [Шесть исходных коммитов калькулятора](07-calculator-before.txt) и [три итоговых](08-calculator-after.txt).
4. [Настройка remotes](09-remotes.txt) и [push одного коммита в два репозитория](10-multi-push.txt).
5. [Cherry-pick исправления](11-cherry-pick.txt), [восстановление через reflog](12-reflog.txt) и [откат через revert](13-revert.txt).
6. [Проверка хука commit-msg](14-hook.txt). Для включения хука в своей копии выполните `git config core.hooksPath scripts/githooks`.
