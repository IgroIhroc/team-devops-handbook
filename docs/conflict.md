# Конфлікт у `.editorconfig`

Від спільного коміту `8661656`, де `indent_size = 8`, створено дві гілки одного автора. У [PR №2](https://github.com/IgroIhroc/team-devops-handbook/pull/2) для shell обрано 4 пробіли, у [PR №3](https://github.com/IgroIhroc/team-devops-handbook/pull/3) — 2. Під час локальної репетиції Git повідомив `CONFLICT (content): Merge conflict in .editorconfig`. Той самий конфлікт видно при перевірці через `git merge-tree 8661656 971aab5 7783148`.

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

Залишили одне правило для `.sh` і `.bash`, щоб обидва розширення використовували однаковий відступ. Чотири пробіли підкреслюють вкладення у shell. Окреме правило для YAML із двома пробілами зберегли.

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
