# Налаштування редактора й Git

`.editorconfig` задає UTF-8, LF і кінцевий перенос рядка. LF дозволяє запускати shell-скрипти з їхнім shebang у Linux. `.gitattributes` зберігає LF для текстових файлів також під час checkout у Windows. У Markdown дозволено кінцеві пробіли, бо два пробіли можуть позначати жорсткий перенос рядка.

| Файли | Відступ | Причина |
| --- | ---: | --- |
| `*.sh` | 4 пробіли | Глибина вкладених `if`, циклів і підкоманд помітна з першого погляду |
| `*.yml`, `*.yaml` | 2 пробіли | Кроки GitHub Actions мають кілька рівнів вкладення. Два пробіли залишають більше місця для команд і значень |

Для перевірки відкрийте порожні `probe.sh` і `probe.yml` у редакторі з підтримкою EditorConfig. Наприклад, у Vim 9 завантажте вбудований пакет через `:packadd editorconfig`, відкрийте файл і виконайте `:setlocal shiftwidth? expandtab?`. Очікування для `.sh` — `shiftwidth=4 expandtab`, для `.yml` — `shiftwidth=2 expandtab`.

## Що виключає `.gitignore`

- `*.tar.gz` — архіви, створені під час локальних вправ.
- `.env` та `.env.*` — локальні змінні середовища. `.env.example` можна версіонувати як шаблон із демонстраційними значеннями.
- `__pycache__/` та `*.py[cod]` — байт-код і кеш Python.
- `*.exe`, `*.out` і `build/` — зібрані програми та каталог збірки. Виконувані файли без розширення складайте в `build/`.

### Перевірка правил

У чистому клоні виконайте ці команди з Git Bash або POSIX-оболонки, де доступні `tar` і C-компілятор `cc`. Назва `ignore-probe` призначена для тимчасових файлів перевірки.

```sh
mkdir ignore-probe
mkdir ignore-probe/__pycache__
printf 'MODE=demo\n' > ignore-probe/.env
printf 'cache\n' > ignore-probe/__pycache__/probe.pyc
tar -czf ignore-probe/sample.tar.gz -C ignore-probe .env
printf 'int main(void) { return 0; }\n' | cc -x c - -o ignore-probe/probe.exe
git check-ignore -v ignore-probe/sample.tar.gz ignore-probe/.env \
    ignore-probe/__pycache__/probe.pyc ignore-probe/probe.exe
git status --short --untracked-files=all
```

`git check-ignore` показує правило для кожного з чотирьох шляхів. `git status` не виводить рядків. `.env` у прикладі містить лише тестове значення, тому його можна безпечно покласти в локальний тестовий архів.
