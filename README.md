# omarchy-plugins

Мои кастомизации панели Omarchy на Quickshell: меню, док и индикаторы рабочих столов.

## Что внутри

| Плагин | Что делает | Клон |
|---|---|---|
| `im.menu` | Меню Omarchy и кнопка меню в баре | `omarchy.menu` |
| `im.dock` | Док (хотбар) на плавающих рабочих столах + сетка приложений | `omarchy.dock` |
| `im.workspaces` | Номера рабочих столов в баре | `omarchy.workspaces` |

Все плагины — изменённые копии штатных плагинов Omarchy, поэтому при установке
штатные версии отключаются, чтобы не было дублей.

## Установка

```bash
git clone https://github.com/otbrosskill/omarchy-plugins.git
cd omarchy-plugins
./install.sh
```

Вручную:

```bash
mkdir -p ~/.config/omarchy/plugins
cp -a im.menu im.dock im.workspaces ~/.config/omarchy/plugins/

omarchy plugin disable omarchy.menu
omarchy plugin disable omarchy.dock
omarchy plugin disable omarchy.workspaces

omarchy plugin enable im.menu
omarchy plugin enable im.dock
omarchy plugin enable im.workspaces
```

После установки перезапустить шелл:

```bash
omarchy-restart-shell
```

## Удаление

```bash
omarchy plugin disable im.menu
omarchy plugin disable im.dock
omarchy plugin disable im.workspaces
rm -r ~/.config/omarchy/plugins/im.menu \
      ~/.config/omarchy/plugins/im.dock \
      ~/.config/omarchy/plugins/im.workspaces

omarchy plugin enable omarchy.menu
omarchy plugin enable omarchy.dock
omarchy plugin enable omarchy.workspaces
```

## Совместимость

Проверено на Omarchy 4.5.0 (Quickshell 0.3.2). Нужен шелл Omarchy с поддержкой
плагинов и `omarchy` CLI.

## Лицензия

MIT. Плагины основаны на коде Omarchy (MIT, Copyright © David Heinemeier Hansson).
