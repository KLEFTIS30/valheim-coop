# Valheim-coop — Valheim 1.0.32 + моды для кооператива

Пиратская сборка **Valheim v1.0.32 (build 27032906)** — последняя на 1 января 2027,
с **BepInEx 5.4.23.6** и набором модов. Кооп через RUNE-эмулятор (Steam не нужен).

## Установка (для друзей)

Одна команда в PowerShell (от админа не обязательно):

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -c "irm https://raw.githubusercontent.com/KLEFTIS30/valheim-coop/main/install.ps1 | iex"
```

Скрипт скачает игру с GitHub (релиз `v1.0.32`, ~6 ГБ, распакуется в `D:\Valheim`),
поставит моды и создаст ярлык **Valheim** на рабочем столе.

## Моды (BepInEx\plugins)

| Мод | Что даёт |
|---|---|
| **Valheim+** (Grantapher 10.4.0) | Тонкая настройка правил: стамина, еда, строительство, лут, телепорты и т.д. Конфиг: `BepInEx\config\valheim_plus.cfg` |
| **PlanBuild** 0.20.0 | Планы построек и чертежи: копируй и stawь целые здания, ротация/симметрия |
| **Wizardry** (Therzie) 1.3.2 | Магия: посохи стихий и крови, маг-сеты, враги, eitr-еда |
| **PlantEverything** 1.21.4 | Культиватор сажает всё: ягоды, Mushrooms, деревья и декор |
| **CraftFromContainers** (Lareins) 5.0.6 | Крафт/плавка/готовка прямо из сундуков рядом |
| **EvuMinimap** 0.2.7 | Миникарта: размер и положение |
| **BetterCrosshair** 1.1.0 | Кастомный прицел: форма, размер, цвета, индикатор врагов |
| **Jotunn** 2.30.1 | Фреймворк для модов |
| **Lareins_Core** | Зависимость CraftFromContainers |

## Как играть по сети

1. Хост: **Начать игру** → создать мир → галка **«Запустить сервер»** → начать.
2. Друзья: **Присоединиться к игре** → вкладка, где вводится IP хоста (прямое подключение).
3. Порты на роутере хоста: **UDP 2456–2457** (открыть/пробросить).
4. Все players с одинаковыми модами (сборка одна — всё уже внутри).

## Файлы сборки

- Сохранения: `%USERPROFILE%\AppData\LocalLow\IronGate\Valheim` (миры + персонажи)
- Настройки Valheim+: `D:\Valheim\BepInEx\config\valheim_plus.cfg`
- Лог модов: `D:\Valheim\BepInEx\LogOutput.log`

## Источники

- Игра: rutgames.net / byrutgame.org (Pioneer, build 27032906 = Steam latest)
- Моды: [Thunderstore](https://valheim.thunderstore.io) + GitHub (Valheim+ Grantapher)
- Эмулятор: RUNE (steam_emu.ini, AppId 892970)

Сборка: TerrikonTech Cowork, 01.01.2027.
