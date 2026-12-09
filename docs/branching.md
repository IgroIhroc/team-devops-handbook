# Гілки, коміти та рецензування

## Гілки та pull request

Починайте кожну окрему зміну від актуальної `main`. Називайте гілку за схемою `feature/<ім'я>-<тема>`, наприклад `feature/illia-readme-template`.

```sh
git switch main
git pull --ff-only
git switch -c feature/illia-readme-template
```

У PR поясніть, що змінюється, як перевірено результат і які випадки варто переглянути. Коли є зауваження, внесіть виправлення окремим комітом у ту саму гілку або поясніть рішення у відповіді. Після цього закрийте обговорення. Зливайте через **Squash and merge**, використовуючи заголовок PR як повідомлення коміту на `main`.

## Формат повідомлення

Перший рядок має вигляд `тип(область): коротка дія`. Область необов'язкова. Для області використовуйте малі латинські літери, цифри й дефіси. Підтримуються типи `feat`, `fix`, `docs`, `test`, `chore`, `ci`, `refactor`, `build`, `style`, `perf` і `revert`.

| Повідомлення | Результат |
| --- | --- |
| `docs(tar): explain archive paths` | Допустиме |
| `fix: handle missing input file` | Допустиме |
| `fix2` | Бракує допустимого типу й опису |
| `Docs(tar): add an example` | Тип має бути в нижньому регістрі |
| `docs(tar):` | Бракує опису |

Застосовуйте той самий формат до заголовка PR. Називайте конкретну зміну, наприклад `docs(tar): explain archive paths`.

Коли треба розв’язати конфлікт після рев’ю, підтягніть `origin/main` через `git fetch origin` і злийте її у feature-гілку командою `git merge origin/main`. Хук і CI пропускають службові merge-коміти. Для відкату використовуйте `git revert --no-commit <sha>`, а потім `git commit -m 'revert(cli): restore previous argument handling'`. Для виправлень після рев’ю створюйте окремий коміт із нормальним повідомленням. GitHub зведе його з рештою змін під час squash-злиття, тому `fixup!` тут не потрібен.

## Встановлення та перевірка хука

Виконайте в корені клону. На Windows команди можна запускати в Git Bash. Якщо в цьому клоні вже налаштовано інший `core.hooksPath`, перевірте його перед заміною.

```sh
hooks_dir="$(git rev-parse --path-format=absolute --git-common-dir)/handbook-hooks"
mkdir -p "$hooks_dir"
cp .githooks/commit-msg .githooks/check-commit-subject.sh "$hooks_dir/"
chmod +x "$hooks_dir/commit-msg"
git config --local core.hooksPath "$hooks_dir"
git config --local --get core.hooksPath
```

Після встановлення Git викликає копію `commit-msg` із метаданих клону. Вона працює і на старих гілках, у яких ще немає `.githooks`. Повторіть встановлення в кожному новому клоні та після оновлення хука. Для перевірки правил без нового коміту виконайте дві команди. Перша поверне `0`, друга — `1`.

```sh
bash .githooks/check-commit-subject.sh 'docs(tar): explain archive paths'
bash .githooks/check-commit-subject.sh 'fix2'
```

GitHub Actions перевіряє заголовок і коміти pull request тим самим скриптом. Після оновлення `main` workflow перевіряє новий коміт і публікує артефакт `changelog` на сторінці запуску. Локально той самий список можна отримати з чинної історії `main`.

```sh
bash scripts/changelog.sh main
```
