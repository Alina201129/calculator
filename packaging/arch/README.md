# Пакет для Arch Linux

Сборка и установка:

```bash
cd packaging/arch
makepkg -si
```

Только собрать пакет:

```bash
cd packaging/arch
makepkg -f
```

Результат - `calculator-1.0-1-any.pkg.tar.zst`.

## Файлы

| Файл | Назначение |
| ------ | ----------- |
| `PKGBUILD` | Инструкция сборки пакета |
| `.SRCINFO` | Метаданные пакета, генерируются: `makepkg --printsrcinfo > .SRCINFO` |
| `calculator.sh` | Лаунчер, устанавливается как `/usr/bin/calculator` |
| `calculator.desktop` | Ярлык для меню приложений |

## Что устанавливается

```
/usr/bin/calculator
/usr/lib/calculator/main.py
/usr/lib/calculator/operations.py
/usr/share/applications/calculator.desktop
```

Исходники (`main.py`, `operations.py`) берутся из корня репозитория и здесь не
дублируются.
