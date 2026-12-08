# Матеріали для захисту

- [Активний ruleset `Protect main`](https://github.com/IgroIhroc/team-devops-handbook/rules/28689066) і [витяг налаштувань із GitHub API](ruleset.json). Для `main` потрібен pull request із закритими обговореннями. Доступне squash-злиття. Мінімум схвалень у сольній конфігурації дорівнює нулю.
- [Успішна перевірка повідомлень у GitHub Actions](https://github.com/IgroIhroc/team-devops-handbook/actions/runs/47187310493).
- GitHub повернув `ACTOR_INELIGIBLE` на запити Code Review для перших трьох pull request. Для цього акаунта GitHub Copilot Code Review недоступний.
- [Розбір локального конфлікту й вимірювання відступів у Vim](../docs/conflict.md).

## Gitignore

Тестовий архів створено через `tar`, а `probe.exe` зібрано через GCC і запущено. Для чотирьох тестових шляхів `git check-ignore -v` повернув такі правила.

~~~text
.gitignore:1:*.tar.gz       ignore-probe/sample.tar.gz
.gitignore:2:.env          ignore-probe/.env
.gitignore:5:__pycache__/   ignore-probe/__pycache__/probe.pyc
.gitignore:7:*.exe          ignore-probe/probe.exe
~~~

`git status --porcelain --untracked-files=all` після створення файлів не вивів рядків.

## Хук

За встановленого `core.hooksPath=.githooks` команда `git commit --allow-empty -m fix2` завершилась помилкою `Invalid commit subject: fix2`. Значення `HEAD` лишилося тим самим. Змістовні повідомлення у форматі `тип(область): опис` пройшли перевірку у справжніх комітах.
