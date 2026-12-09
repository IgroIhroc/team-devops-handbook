# Матеріали для захисту

- [Чинний ruleset `Protect main`](https://github.com/IgroIhroc/team-devops-handbook/rules/28689066). [Скріншот](ruleset.jpg) і [витяг API](ruleset.json) показують вимогу PR, одного схвалення, схвалення від Code Owner для файлів із власником, закритих обговорень і успішної перевірки `Commit conventions`. Для злиття доступний squash.
- [Успішна перевірка комітів у GitHub Actions після правок](https://github.com/IgroIhroc/team-devops-handbook/actions/runs/48192938885).
- [Перевірка PR №2 обов’язковим статусом `Commit conventions`](https://github.com/IgroIhroc/team-devops-handbook/actions/runs/48193979254).
- [Запуск на `main`, що створив артефакт `changelog`](https://github.com/IgroIhroc/team-devops-handbook/actions/runs/48193778139).
- [Розбір конфлікту й вимірювання відступів у Vim](../docs/conflict.md). [Вивід Git із конфліктом у PR №3](pr3-conflict.txt).

## Рецензування

- [Рев’ю PR №1](https://github.com/IgroIhroc/team-devops-handbook/pull/1#pullrequestreview-6251706124). `w1xes` перевірив хук, CI та правила. `IgroIhroc` вніс правки окремим комітом `6fa0386`.
- [Рев’ю PR №2](https://github.com/IgroIhroc/team-devops-handbook/pull/2#pullrequestreview-6251706295). `w1xes` вказав на неповне покриття shell-файлів, пояснення відступів і пропущений `prod.env`. Правки в коміті `971aab5`.
- [Рев’ю PR №3](https://github.com/IgroIhroc/team-devops-handbook/pull/3#pullrequestreview-6251706469). `w1xes` описав, чому вибір усієї альтернативної версії прибрав би правила YAML і Markdown.

У всіх трьох PR автор — `IgroIhroc`, рецензент — `w1xes`. Під час цієї роботи ролями не мінялися.

## Gitignore

Тестовий архів створено через `tar`, а `probe.exe` зібрано через GCC. Після рев’ю повторно виконано приклад із довідника. `git check-ignore -v` повернув такі правила.

~~~text
.gitignore:1:*.tar.gz       ignore-probe/sample.tar.gz
.gitignore:4:*.env          ignore-probe/.env
.gitignore:4:*.env          ignore-probe/prod.env
.gitignore:6:__pycache__/   ignore-probe/__pycache__/probe.pyc
.gitignore:8:*.exe          ignore-probe/probe.exe
~~~

`git status --porcelain --untracked-files=all` після створення файлів не вивів рядків.

## Хук

У тестовому клоні встановлений хук відхилив `git commit --allow-empty -m wip` навіть на старій гілці без `.githooks`. Значення `HEAD` лишилося тим самим. Два звичайні коміти з коректними повідомленнями та автоматичний `git merge --no-edit` пройшли.

## Приклад tar

`tar -tzf sample.tar.gz` показав `note.txt`. Після розпакування `cmp` підтвердив однаковий вміст. Перегляд відсутнього архіву повернув код `2` у перевіреному оточенні.

## Перейменування клону й push

Тимчасовий клон перейменовано з `handbook-original` на `handbook-renamed`. До й після перейменування `git remote -v` показав той самий `origin`.

~~~text
origin  https://github.com/IgroIhroc/team-devops-handbook.git (fetch)
origin  https://github.com/IgroIhroc/team-devops-handbook.git (push)
~~~

З перейменованого клону виконано `git push origin feature/illia-shell-indent-alternative`. `git ls-remote` підтвердив коміт [`6a941a3`](https://github.com/IgroIhroc/team-devops-handbook/commit/6a941a34f420969472e2bb42194f4ca8b82ef983) на віддаленій гілці.
