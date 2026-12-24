## Общие настройки

ui-options-title = Настройки игры
ui-options-tab-accessibility = Доступность
ui-options-tab-admin = Админ
ui-options-tab-graphics = Графика
ui-options-tab-controls = Управление
ui-options-tab-audio = Звук
ui-options-tab-network = Сеть
ui-options-tab-misc = Разное

ui-options-apply = Сохранить и применить
ui-options-reset-all = Сбросить изменения
ui-options-default = Сбросить настройки по умолчанию

ui-options-value-percent = { TOSTRING($value, "P0") }

# Общие настройки

ui-options-discordrich = Включить расширенное присутствие в Discord
ui-options-general-ui-style = Стиль интерфейса
ui-options-general-discord = Discord
ui-options-general-cursor = Курсор
ui-options-general-speech = Речь
ui-options-general-storage = Хранилище
ui-options-general-accessibility = Доступность

# Дополнительные настройки RMC14
ui-options-general-lobby = Лобби
ui-options-general-chat-translation = Перевод чата
ui-options-chat-translate-enabled = Включить автоматический перевод чата
ui-options-chat-translate-language = Переводить чат на:
ui-options-chat-translate-language-off = Не переводить
ui-options-chat-translate-api = API LibreTranslate:
ui-options-chat-translate-api-placeholder = http://127.0.0.1:5500/translate
ui-options-chat-translate-api-help = Запустите локальный сервер LibreTranslate. Оставьте адрес по умолчанию, если не меняли порт.

## Настройки звука

ui-options-master-volume = Общая громкость:
ui-options-midi-volume = Громкость MIDI (музыкальных инструментов):
ui-options-ambient-music-volume = Громкость фоновой музыки:
ui-options-ambience-volume = Громкость звуков окружения:
ui-options-lobby-volume = Громкость музыки в лобби и при завершении раунда:
ui-options-interface-volume = Громкость интерфейса:
ui-options-ambience-max-sounds = Максимум одновременно воспроизводимых звуков окружения:
ui-options-lobby-music = Музыка в лобби и при завершении раунда
ui-options-restart-sounds = Звуки перезапуска раунда
ui-options-event-music = Музыка событий
ui-options-admin-sounds = Воспроизводить звуки администраторов
ui-options-bwoink-sound = Воспроизводить звук уведомления AHelp
ui-options-audio-device = Устройство вывода звука:
ui-options-audio-device-default = Системное по умолчанию
ui-options-audio-hrtf = Включить обработку звука HRTF (требуется перезапуск)
ui-options-volume-label = Громкость

# RMC14
ui-options-audio-device-unavailable = Устройство недоступно
# RMC14

## Настройки графики

ui-options-display-label = Экран
ui-options-quality-label = Качество
ui-options-misc-label = Прочее
ui-options-interface-label = Интерфейс

ui-options-auto-fill-highlights = Автоматически заполнять подсветку данными персонажа
ui-options-highlights-color = Цвет подсветки:
ui-options-highlights-color-example = Это пример подсвеченного текста!
ui-options-show-held-item = Показывать предмет в руке рядом с курсором
ui-options-show-combat-mode-indicators = Показывать индикаторы боевого режима рядом с курсором
ui-options-opaque-storage-window = Непрозрачное окно хранилища
ui-options-show-ooc-patron-color = Показывать цвет ника Patreon в OOC
ui-options-show-looc-on-head = Показывать сообщения LOOC над головами персонажей
ui-options-fancy-speech = Показывать имена в речевых облачках
ui-options-fancy-name-background = Добавлять фон под имена в речевых облачках
ui-options-vsync = Вертикальная синхронизация (VSync)
ui-options-fullscreen = Полноэкранный режим
ui-options-lighting-label = Качество освещения:
ui-options-lighting-very-low = Очень низкое
ui-options-lighting-low = Низкое
ui-options-lighting-medium = Среднее
ui-options-lighting-high = Высокое
ui-options-scale-label = Масштаб интерфейса:
ui-options-scale-auto = Автоматически ({ TOSTRING($scale, "P0") })
ui-options-scale-75 = 75%
ui-options-scale-100 = 100%
ui-options-scale-125 = 125%
ui-options-scale-150 = 150%
ui-options-scale-175 = 175%
ui-options-scale-200 = 200%
ui-options-hud-theme = Тема HUD:
ui-options-hud-theme-default = По умолчанию
ui-options-hud-theme-plasmafire = Плазменное пламя
ui-options-hud-theme-slimecore = Слаймкор
ui-options-hud-theme-clockwork = Механизм
ui-options-hud-theme-retro = Ретро
ui-options-hud-theme-minimalist = Минимализм
ui-options-hud-theme-ashen = Пепельная
ui-options-hud-layout-default = По умолчанию
ui-options-hud-layout-separated = Раздельная
ui-options-vp-stretch = Растягивать игровую область под размер окна
ui-options-vp-scale = Фиксированный масштаб игровой области:
ui-options-vp-scale-value = x{ $scale }
ui-options-vp-integer-scaling = Предпочитать целочисленное масштабирование (возможно появление чёрных полос или обрезка изображения)
ui-options-vp-integer-scaling-tooltip = Если параметр включён, при определённых разрешениях игровая область будет масштабироваться с целочисленным коэффициентом.
    Это обеспечивает чёткое отображение текстур, но может привести к появлению чёрных полос сверху или снизу экрана
    либо к тому, что часть игровой области окажется за пределами экрана.
ui-options-vp-vertical-fit = Подгонять игровую область по высоте
ui-options-vp-vertical-fit-tooltip = Если параметр включён, при подгонке игровой области под экран будет учитываться только вертикальная ось.
    Если экран меньше игровой области, изображение будет обрезано по горизонтали.
ui-options-vp-low-res = Игровая область в низком разрешении
ui-options-parallax-low-quality = Упрощённый параллакс (фон)
ui-options-ambient-occlusion = Отображать окружающее затенение
ui-options-fps-counter = Показывать счётчик FPS
ui-options-vp-width = Ширина игровой области:
ui-options-hud-layout = Расположение HUD:

## Настройки управления

ui-options-binds-reset-all = Сбросить ВСЕ назначения клавиш
ui-options-binds-explanation = Нажмите, чтобы изменить клавишу; щёлкните правой кнопкой мыши, чтобы очистить назначение
ui-options-unbound = Не назначено
ui-options-bind-reset = Сбросить
ui-options-key-prompt = Нажмите клавишу...

ui-options-header-movement = Передвижение
ui-options-header-camera = Камера
ui-options-header-interaction-basic = Основное взаимодействие
ui-options-header-interaction-adv = Расширенное взаимодействие
ui-options-header-ui = Интерфейс
ui-options-header-misc = Разное
ui-options-header-hotbar = Панель быстрого доступа
ui-options-header-shuttle = Шаттл
ui-options-header-map-editor = Редактор карт
ui-options-header-dev = Разработка
ui-options-header-general = Общие
ui-options-header-text-cursor = Текстовый курсор
ui-options-header-text-cursor-select = Выделение текста
ui-options-header-text-edit = Редактирование текста
ui-options-header-text-chat = Чат
ui-options-header-text-other = Прочий ввод текста

ui-options-hotkey-keymap = Использовать раскладку клавиатуры US QWERTY
ui-options-hotkey-toggle-walk = Переключать режим ходьбы
ui-options-hold-to-attack-melee = Удерживать для атаки (ближний бой)
ui-options-hold-to-attack-ranged = Удерживать для атаки (дальний бой)

ui-options-function-move-up = Двигаться вверх
ui-options-function-move-left = Двигаться влево
ui-options-function-move-down = Двигаться вниз
ui-options-function-move-right = Двигаться вправо
ui-options-function-walk = Идти шагом

ui-options-function-camera-rotate-left = Повернуть камеру влево
ui-options-function-camera-rotate-right = Повернуть камеру вправо
ui-options-function-camera-reset = Сбросить положение камеры
ui-options-function-zoom-in = Приблизить
ui-options-function-zoom-out = Отдалить
ui-options-function-reset-zoom = Сбросить масштаб

ui-options-function-use = Использовать
ui-options-function-use-secondary = Использовать (дополнительно)
ui-options-function-alt-use = Альтернативное использование
ui-options-function-wide-attack = Широкая атака
ui-options-function-activate-item-in-hand = Активировать предмет в руке
ui-options-function-alt-activate-item-in-hand = Альтернативно активировать предмет в руке
ui-options-function-activate-item-in-world = Активировать предмет в игровом мире
ui-options-function-alt-activate-item-in-world = Альтернативно активировать предмет в игровом мире
ui-options-function-drop = Выбросить предмет из руки
ui-options-function-examine-entity = Осмотреть
ui-options-function-swap-hands = Сменить руку
ui-options-function-swap-hands-reverse = Сменить руку (в обратном порядке)
ui-options-function-move-stored-item = Переместить предмет в хранилище
ui-options-function-rotate-stored-item = Повернуть предмет в хранилище
ui-options-function-save-item-location = Сохранить положение предмета
ui-options-static-storage-ui = Закрепить окно хранилища на панели быстрого доступа
ui-options-function-smart-equip-suit-storage = Быстро убрать предмет в хранилище костюма
ui-options-function-smart-equip-pocket1 = Быстро убрать предмет в карман 1
ui-options-function-smart-equip-pocket2 = Быстро убрать предмет в карман 2

ui-options-function-smart-equip-backpack = Быстро убрать предмет в рюкзак
ui-options-function-smart-equip-belt = Быстро убрать предмет на пояс
ui-options-function-open-backpack = Открыть рюкзак
ui-options-function-open-belt = Открыть пояс
ui-options-function-throw-item-in-hand = Бросить предмет из руки
ui-options-function-try-pull-object = Потянуть объект
ui-options-function-move-pulled-object = Переместить подтягиваемый объект
ui-options-function-release-pulled-object = Отпустить объект
ui-options-function-point = Указать на место
ui-options-function-rotate-object-clockwise = Повернуть по часовой стрелке
ui-options-function-rotate-object-counterclockwise = Повернуть против часовой стрелки
ui-options-function-flip-object = Перевернуть объект

ui-options-function-focus-chat-input-window = Перейти к вводу сообщения в чат
ui-options-function-focus-local-chat-window = Перейти к вводу сообщения в IC-чат
ui-options-function-focus-emote = Перейти к вводу эмоции
ui-options-function-focus-whisper-chat-window = Перейти к вводу сообщения в шёпот
ui-options-function-focus-radio-window = Перейти к вводу сообщения в радио
ui-options-function-focus-looc-window = Перейти к вводу сообщения в LOOC
ui-options-function-focus-ooc-window = Перейти к вводу сообщения в OOC
ui-options-function-focus-admin-chat-window = Перейти к вводу сообщения в админ-чат
ui-options-function-focus-dead-chat-window = Перейти к вводу сообщения в чат призраков
ui-options-function-focus-console-chat-window = Перейти к вводу сообщения в консольный чат
ui-options-function-cycle-chat-channel-forward = Переключить канал чата вперёд
ui-options-function-cycle-chat-channel-backward = Переключить канал чата назад
ui-options-function-open-character-menu = Открыть меню персонажа
ui-options-function-open-context-menu = Открыть контекстное меню
ui-options-function-open-crafting-menu = Открыть меню крафта
ui-options-function-open-inventory-menu = Открыть инвентарь
ui-options-function-open-a-help = Открыть AHelp (помощь администраторов и менторов)
ui-options-function-open-abilities-menu = Открыть меню действий
ui-options-function-open-emotes-menu = Открыть меню эмоций
ui-options-function-toggle-round-end-summary-window = Показать или скрыть окно итогов раунда
ui-options-function-open-entity-spawn-window = Открыть меню создания сущностей
ui-options-function-open-sandbox-window = Открыть меню песочницы
ui-options-function-open-tile-spawn-window = Открыть меню создания тайлов
ui-options-function-open-decal-spawn-window = Открыть меню создания декалей
ui-options-function-open-admin-menu = Открыть меню администратора
ui-options-function-open-guidebook = Открыть руководство
ui-options-function-window-close-all = Закрыть все окна
ui-options-function-window-close-recent = Закрыть последнее окно
ui-options-function-show-escape-menu = Открыть или закрыть игровое меню
ui-options-function-escape-context = Закрыть последнее окно или открыть игровое меню

ui-options-function-take-screenshot = Сделать снимок экрана
ui-options-function-take-screenshot-no-ui = Сделать снимок экрана (без интерфейса)
ui-options-function-toggle-fullscreen = Переключить полноэкранный режим

ui-options-function-editor-place-object = Разместить объект
ui-options-function-editor-cancel-place = Отменить размещение
ui-options-function-editor-grid-place = Разместить по сетке
ui-options-function-editor-line-place = Разместить линией
ui-options-function-editor-rotate-object = Повернуть объект
ui-options-function-editor-flip-object = Отразить объект
ui-options-function-editor-copy-object = Копировать объект

ui-options-function-show-debug-console = Открыть консоль
ui-options-function-show-debug-monitors = Показать отладочные индикаторы
ui-options-function-inspect-entity = Исследовать сущность
ui-options-function-hide-ui = Скрыть интерфейс

ui-options-function-hotbar1 = Ячейка панели быстрого доступа 1
ui-options-function-hotbar2 = Ячейка панели быстрого доступа 2
ui-options-function-hotbar3 = Ячейка панели быстрого доступа 3
ui-options-function-hotbar4 = Ячейка панели быстрого доступа 4
ui-options-function-hotbar5 = Ячейка панели быстрого доступа 5
ui-options-function-hotbar6 = Ячейка панели быстрого доступа 6
ui-options-function-hotbar7 = Ячейка панели быстрого доступа 7
ui-options-function-hotbar8 = Ячейка панели быстрого доступа 8
ui-options-function-hotbar9 = Ячейка панели быстрого доступа 9
ui-options-function-hotbar0 = Ячейка панели быстрого доступа 0
ui-options-function-hotbar-shift1 = Ячейка панели быстрого доступа Shift+1
ui-options-function-hotbar-shift2 = Ячейка панели быстрого доступа Shift+2
ui-options-function-hotbar-shift3 = Ячейка панели быстрого доступа Shift+3
ui-options-function-hotbar-shift4 = Ячейка панели быстрого доступа Shift+4
ui-options-function-hotbar-shift5 = Ячейка панели быстрого доступа Shift+5
ui-options-function-hotbar-shift6 = Ячейка панели быстрого доступа Shift+6
ui-options-function-hotbar-shift7 = Ячейка панели быстрого доступа Shift+7
ui-options-function-hotbar-shift8 = Ячейка панели быстрого доступа Shift+8
ui-options-function-hotbar-shift9 = Ячейка панели быстрого доступа Shift+9
ui-options-function-hotbar-shift0 = Ячейка панели быстрого доступа Shift+0
ui-options-function-loadout1 = Набор панели быстрого доступа 1
ui-options-function-loadout2 = Набор панели быстрого доступа 2
ui-options-function-loadout3 = Набор панели быстрого доступа 3
ui-options-function-loadout4 = Набор панели быстрого доступа 4
ui-options-function-loadout5 = Набор панели быстрого доступа 5
ui-options-function-loadout6 = Набор панели быстрого доступа 6
ui-options-function-loadout7 = Набор панели быстрого доступа 7
ui-options-function-loadout8 = Набор панели быстрого доступа 8
ui-options-function-loadout9 = Набор панели быстрого доступа 9
ui-options-function-loadout0 = Набор панели быстрого доступа 0
ui-options-function-loadoutshift1 = Набор панели быстрого доступа Shift+1
ui-options-function-loadoutshift2 = Набор панели быстрого доступа Shift+2
ui-options-function-loadoutshift3 = Набор панели быстрого доступа Shift+3
ui-options-function-loadoutshift4 = Набор панели быстрого доступа Shift+4
ui-options-function-loadoutshift5 = Набор панели быстрого доступа Shift+5
ui-options-function-loadoutshift6 = Набор панели быстрого доступа Shift+6
ui-options-function-loadoutshift7 = Набор панели быстрого доступа Shift+7
ui-options-function-loadoutshift8 = Набор панели быстрого доступа Shift+8
ui-options-function-loadoutshift9 = Набор панели быстрого доступа Shift+9
ui-options-function-loadoutshift0 = Набор панели быстрого доступа Shift+0

ui-options-function-shuttle-strafe-up = Движение шаттла вверх
ui-options-function-shuttle-strafe-right = Движение шаттла вправо
ui-options-function-shuttle-strafe-left = Движение шаттла влево
ui-options-function-shuttle-strafe-down = Движение шаттла вниз
ui-options-function-shuttle-rotate-left = Поворот шаттла влево
ui-options-function-shuttle-rotate-right = Поворот шаттла вправо
ui-options-function-shuttle-brake = Торможение шаттла

ui-options-function-text-cursor-left = Переместить курсор влево
ui-options-function-text-cursor-right = Переместить курсор вправо
ui-options-function-text-cursor-up = Переместить курсор вверх
ui-options-function-text-cursor-down = Переместить курсор вниз
ui-options-function-text-cursor-word-left = Переместить курсор на слово влево
ui-options-function-text-cursor-word-right = Переместить курсор на слово вправо
ui-options-function-text-cursor-begin = Переместить курсор в начало строки
ui-options-function-text-cursor-end = Переместить курсор в конец строки
ui-options-function-text-cursor-select = Выделить текст
ui-options-function-text-cursor-select-left = Расширить выделение влево
ui-options-function-text-cursor-select-right = Расширить выделение вправо
ui-options-function-text-cursor-select-up = Расширить выделение вверх
ui-options-function-text-cursor-select-down = Расширить выделение вниз
ui-options-function-text-cursor-select-word-left = Расширить выделение на слово влево
ui-options-function-text-cursor-select-word-right = Расширить выделение на слово вправо
ui-options-function-text-cursor-select-begin = Расширить выделение до начала строки
ui-options-function-text-cursor-select-end = Расширить выделение до конца строки
ui-options-function-text-backspace = Удалить символ слева
ui-options-function-text-delete = Удалить символ справа
ui-options-function-text-word-backspace = Удалить слово слева
ui-options-function-text-word-delete = Удалить слово справа
ui-options-function-text-newline = Перейти на новую строку
ui-options-function-text-submit = Отправить
ui-options-function-multiline-text-submit = Отправить многострочный текст
ui-options-function-text-select-all = Выделить всё
ui-options-function-text-copy = Копировать
ui-options-function-text-cut = Вырезать
ui-options-function-text-paste = Вставить
ui-options-function-text-history-prev = Предыдущая запись в истории
ui-options-function-text-history-next = Следующая запись в истории
ui-options-function-text-release-focus = Снять фокус
ui-options-function-text-scroll-to-bottom = Прокрутить вниз
ui-options-function-text-tab-complete = Автодополнение по Tab
ui-options-function-text-complete-next = Следующий вариант автодополнения
ui-options-function-text-complete-prev = Предыдущий вариант автодополнения

## Настройки сети

ui-options-net-predict = Предсказание на стороне клиента
ui-options-net-interp-ratio = Размер буфера интерполяции
ui-options-net-interp-ratio-tooltip = Увеличение этого значения обычно повышает устойчивость игры к потере пакетов
    при передаче данных от сервера клиенту. Однако это также немного увеличивает задержку
    и заставляет клиент предсказывать больше будущих тиков.
ui-options-net-predict-tick-bias = Смещение тиков предсказания
ui-options-net-predict-tick-bias-tooltip = Увеличение этого значения обычно повышает устойчивость игры к потере пакетов
    при передаче данных от клиента серверу. Однако это также немного увеличивает задержку
    и заставляет клиент предсказывать больше будущих тиков.
ui-options-net-pvs-spawn = Лимит появления сущностей PVS
ui-options-net-pvs-spawn-tooltip = Ограничивает скорость, с которой сервер отправляет клиенту данные о вновь созданных сущностях.
    Снижение значения может уменьшить подтормаживания при появлении сущностей,
    но может привести к их внезапному появлению на экране.
ui-options-net-pvs-entry = Лимит появления видимых сущностей PVS
ui-options-net-pvs-entry-tooltip = Ограничивает скорость, с которой сервер отправляет клиенту данные о новых сущностях,
    попадающих в поле зрения. Снижение значения может уменьшить подтормаживания,
    но может привести к внезапному появлению сущностей на экране.
ui-options-net-pvs-leave = Скорость удаления сущностей PVS
ui-options-net-pvs-leave-tooltip = Ограничивает скорость, с которой клиент удаляет сущности, вышедшие из поля зрения.
    Снижение значения может уменьшить подтормаживания при перемещении,
    но иногда может привести к ошибкам предсказания и другим проблемам.

## Команда открытия окна настроек

cmd-options-desc = Открывает меню настроек; при необходимости можно сразу выбрать вкладку.
cmd-options-help = Использование: options [tab]

## Настройки доступности

ui-options-accessability-header-visuals = Изображение
ui-options-accessability-header-content = Содержимое

ui-options-enable-color-name = Раскрашивать имена персонажей
ui-options-colorblind-friendly = Режим для людей с нарушением цветового зрения
ui-options-reduced-motion = Уменьшить интенсивность движения визуальных эффектов
ui-options-screen-shake-intensity = Интенсивность тряски экрана

ui-options-chat-window-opacity = Непрозрачность окна чата
ui-options-speech-bubble-text-opacity = Непрозрачность текста в речевом облачке
ui-options-speech-bubble-speaker-opacity = Непрозрачность имени говорящего в речевом облачке
ui-options-speech-bubble-background-opacity = Непрозрачность фона речевого облачка

ui-options-censor-nudity = Скрывать наготу персонажей

## Настройки администратора

ui-options-admin-player-panel = Список игроков в меню администратора

ui-options-admin-player-tab-symbol-setting = Отображение символов антагонистов в списке персонажей
ui-options-admin-player-tab-symbol-setting-off = Не показывать символ антагониста
ui-options-admin-player-tab-symbol-setting-basic = Показывать стандартный символ антагониста
ui-options-admin-player-tab-symbol-setting-specific = Показывать символ конкретного антагониста

ui-options-admin-player-tab-role-setting = Настройки отображения ролей
ui-options-admin-player-tab-role-setting-roletype = Показывать тип роли
ui-options-admin-player-tab-role-setting-subtype = Показывать подтип роли
ui-options-admin-player-tab-role-setting-roletypesubtype = Показывать тип и подтип роли
ui-options-admin-player-tab-role-setting-subtyperoletype = Показывать подтип и тип роли

ui-options-admin-player-tab-color-setting = Настройки цветов
ui-options-admin-player-tab-color-setting-off = Не использовать цвета
ui-options-admin-player-tab-color-setting-character = Раскрашивать имена персонажей-антагонистов
ui-options-admin-player-tab-color-setting-roletype = Раскрашивать все типы ролей
ui-options-admin-player-tab-color-setting-both = Раскрашивать и имена персонажей, и типы ролей

ui-options-admin-overlay-title = Оверлей администратора

ui-options-admin-overlay-antag-format = Формат отображения антагониста
ui-options-admin-overlay-antag-format-binary = Показывать статус антагониста
ui-options-admin-overlay-antag-format-roletype = Показывать тип роли
ui-options-admin-overlay-antag-format-subtype = Показывать подтип роли

ui-options-admin-overlay-antag-symbol = Символ антагониста
ui-options-admin-overlay-antag-symbol-off = Не показывать символ антагониста
ui-options-admin-overlay-antag-symbol-basic = Показывать стандартный символ антагониста
ui-options-admin-overlay-antag-symbol-specific = Показывать символ конкретного антагониста

ui-options-admin-enable-overlay-playtime = Показывать время в игре
ui-options-admin-enable-overlay-starting-job = Показывать начальную профессию
ui-options-admin-overlay-merge-distance = Расстояние объединения элементов оверлея
ui-options-admin-overlay-ghost-fade-distance = Расстояние от курсора, на котором оверлей призрака начинает исчезать
ui-options-admin-overlay-ghost-hide-distance = Расстояние от курсора, на котором оверлей призрака скрывается

# Дополнительные параметры оформления интерфейса
ui-options-ui-color-theme = Цветовая тема интерфейса:
ui-options-ui-color-theme-green = Зелёная
ui-options-ui-color-theme-blue = Синяя
ui-options-ui-color-theme-gray = Серая
ui-options-lobby-ui-style = Стиль интерфейса лобби:
ui-options-lobby-ui-style-new = Новый
ui-options-lobby-ui-style-old = Классический
ui-options-lobby-background-preset = Фон лобби:
ui-options-lobby-background-preset-console = Консоль
ui-options-lobby-background-preset-community = Сообщество
ui-options-lobby-background-preset-rmca = RMCA
ui-options-lobby-invert-sides = Поменять стороны лобби местами
