# Налаштування редактора й Git

| Властивість | Навіщо потрібна |
| --- | --- |
| `root = true` | Зупиняє пошук у батьківських каталогах, щоб особисті правила редактора за межами клону не змінювали довідник |
| `charset = utf-8` | Зберігає українські тексти й приклади в одному кодуванні на різних платформах |
| `end_of_line = lf` | Дає запускати shell-скрипти з їхнім shebang у Linux. `.gitattributes` також зберігає LF для тексту під час checkout у Windows |
| `insert_final_newline = true` | Завершує останній рядок і зменшує шум у diff під час дописування файлів |
| `trim_trailing_whitespace = true` | Прибирає випадкові пробіли наприкінці рядків. Виняток для Markdown зберігає два пробіли, які можуть позначати жорсткий перенос |
| `indent_style = space` | Задає однакову ширину видимого відступу незалежно від ширини табуляції. YAML потребує пробілів для відступів |

| Файли | Відступ | Причина |
| --- | ---: | --- |
| `*.sh`, `*.bash`, `.githooks/commit-msg` | 4 пробіли | Вкладені `if` та цикли виразніші, ніж із двома пробілами. Чотири пробіли займають менше місця за стартові вісім |
| `*.yml`, `*.yaml` | 2 пробіли | Кроки GitHub Actions мають кілька рівнів вкладення. Два пробіли залишають більше місця для команд і значень |

Для перевірки відкрийте `probe.sh`, `probe.bash`, `.githooks/commit-msg` і `probe.yml` у редакторі з підтримкою EditorConfig. У Vim 9 завантажте вбудований пакет через `:packadd editorconfig` і для кожного файла виконайте `:setlocal shiftwidth? expandtab?`. Для трьох shell-файлів очікуйте `shiftwidth=4 expandtab`, для `.yml` — `shiftwidth=2 expandtab`.

## Що виключає `.gitignore`

- `*.tar.gz` — архіви, створені під час локальних вправ.
- `.env`, `.env.*` та `*.env` — локальні змінні середовища, зокрема `prod.env`. `.env.example` можна версіонувати як шаблон із демонстраційними значеннями.
- `__pycache__/` та `*.py[cod]` — байт-код і кеш Python.
- `*.exe`, `*.out` і `build/` — зібрані програми та каталог збірки. Виконувані файли без розширення складайте в `build/`.

### Перевірка правил

У чистому клоні виконайте ці команди з Git Bash або POSIX-оболонки, де доступні `tar` і C-компілятор `cc`. Підоболонка створює окрему тестову теку й прибирає створені файли під час виходу.

```sh
(
    set -eu
    probe=$(mktemp -d ./ignore-probe.XXXXXX)
    trap 'rm -f -- "$probe/.env" "$probe/prod.env" "$probe/sample.tar.gz" "$probe/probe.exe" "$probe/__pycache__/probe.pyc"; rmdir -- "$probe/__pycache__" "$probe"' EXIT
    mkdir "$probe/__pycache__"
    printf 'MODE=demo\n' > "$probe/.env"
    printf 'MODE=demo\n' > "$probe/prod.env"
    printf 'cache\n' > "$probe/__pycache__/probe.pyc"
    tar -czf "$probe/sample.tar.gz" -C "$probe" .env
    printf 'int main(void) { return 0; }\n' | cc -x c - -o "$probe/probe.exe"
    git check-ignore -v "$probe/sample.tar.gz" "$probe/.env" "$probe/prod.env" \
        "$probe/__pycache__/probe.pyc" "$probe/probe.exe"
    git status --short --untracked-files=all
)
```

`git check-ignore` показує правило для п’яти шляхів. `git status` не виводить рядків. `.env` у прикладі містить лише тестове значення, тому його можна безпечно покласти в локальний тестовий архів.
