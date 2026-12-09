# Конфлікт у `.editorconfig`

Від спільного коміту `8661656`, де `indent_size = 8`, створено дві гілки одного автора. У [PR №2](https://github.com/IgroIhroc/team-devops-handbook/pull/2) для shell обрано 4 пробіли, у [PR №3](https://github.com/IgroIhroc/team-devops-handbook/pull/3) — 2. Після squash-злиття №2 GitHub позначив №3 як конфліктний. Команда `git merge origin/main` у гілці №3 підтвердила `UU .editorconfig`. [Доказ конфлікту](../assets/pr3-conflict.txt).

## Помилкове розв'язання

Залишили два блоки для тих самих файлів. EditorConfig прочитав обидва, а нижній перевизначив значення.

~~~ini
[*.sh]
indent_style = space
indent_size = 4

[*.sh]
indent_style = space
indent_size = 2
~~~

`w1xes` також вказав, що вибір усієї версії з гілки PR №3 через `git checkout --ours -- .editorconfig` скинув би окремі правила для YAML і Markdown. Файл після цього залишився б синтаксично коректним. [Рев’ю](https://github.com/IgroIhroc/team-devops-handbook/pull/3#pullrequestreview-6251706469).

## Правильне розв'язання

Залишили вже перевірену версію з `main`. Одне правило дає `.sh` і `.bash` однаковий відступ у 4 пробіли. Також зберегли 4 пробіли для хука, 2 для YAML і виняток для кінцевих пробілів у Markdown.

~~~ini
[*.{sh,bash}]
indent_style = space
indent_size = 4
~~~

| Файл | Помилковий варіант у Vim | Правильний варіант у Vim |
| --- | --- | --- |
| `probe.sh` | 2 пробіли | 4 пробіли |
| `probe.bash` | стандартні налаштування Vim, `shiftwidth=8`, табуляція | 4 пробіли |
| `probe.yml` | 2 пробіли | 2 пробіли |

Для вимірювання у Vim 9 використано `:packadd editorconfig` та `:setlocal shiftwidth? expandtab?`. [Специфікація EditorConfig](https://spec.editorconfig.org/#file-processing).
