# Пакет для Debian

Пакет собирается из исходников репозитория. Готовый `.deb` в git не хранится:
здесь лежат только файлы сборки, приложение берётся из корня репозитория.

## Требования

- Debian 10+ или Ubuntu 20.04+;
- `dpkg-deb` (входит в пакет `dpkg`);
- для запуска нужны `python3` и `python3-tk` — они указаны в зависимостях
  пакета, `apt` установит их автоматически.

## Сборка

Из корня репозитория:

```bash
cd packaging/debian
./build.sh
```

Результат: `packaging/debian/calc-tkinter_1.0.0_all.deb`.

Версия и архитектура берутся из `DEBIAN/control`. Чтобы выпустить другую
версию, измените поле `Version` и снова запустите `./build.sh`.

## Установка

```bash
sudo apt install ./packaging/debian/calc-tkinter_1.0.0_all.deb
```

## Запуск

Из меню приложений («Калькулятор») или из терминала:

```bash
calc-tkinter
```

## Удаление

```bash
sudo apt remove calc-tkinter
```

## Файлы

| Файл | Назначение |
| ------ | ----------- |
| `build.sh` | Собирает пакет: раскладывает файлы во временный каталог и вызывает `dpkg-deb` |
| `DEBIAN/control` | Метаданные пакета и зависимости |
| `DEBIAN/postinst`, `DEBIAN/postrm` | Обновляют кэш ярлыков при установке и удалении |
| `calc-tkinter.sh` | Лаунчер, устанавливается как `/usr/bin/calc-tkinter` |
| `calc-tkinter.desktop` | Ярлык для меню приложений |

## Что устанавливается

```
/usr/bin/calc-tkinter
/usr/share/calc-tkinter/main.py
/usr/share/calc-tkinter/operations.py
/usr/share/applications/calc-tkinter.desktop
```

Исходники (`main.py`, `operations.py`) берутся из корня репозитория и здесь не
дублируются.
