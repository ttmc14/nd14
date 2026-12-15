rmc-dropship-pre-flight-fueling =
    Десантный корабль всё ещё проходит предполётную дозаправку. Взлёт возможен через { $minutes } { $minutes ->
        [one] минуту
        [few] минуты
       *[other] минут
    }.
rmc-dropship-pre-hijack =
    Этот терминал будет заблокирован ещё { $minutes } { $minutes ->
        [one] минуту
        [few] минуты
       *[other] минут
    }.
rmc-dropship-invalid-hijack = Индикаторы на терминале мигают, но вы не понимаете, что это значит.

rmc-dropship-terminal-clueless = Вы растерянно смотрите на «{ $terminal }».
rmc-dropship-no-destinations-nearby = Рядом нет подходящих площадок для посадки десантного корабля!
rmc-dropship-already-incoming = Сюда уже летит десантный корабль!
rmc-dropship-already-here = Здесь уже находится десантный корабль!
rmc-dropship-not-primary-shuttle = Шаттл не отвечает. Похоже, это не основной борт.
rmc-dropship-call-to-location = Вы вызываете десантный корабль к своей позиции.
rmc-dropship-none-available = Нет доступных десантных кораблей. Повторите попытку позже.
rmc-dropship-no-remote-control = На этом десантном корабле отключено дистанционное управление.
rmc-dropship-busy = Десантный корабль занят. Повторите попытку позже.
rmc-dropship-now-on-its-way = Этот десантный корабль уже в пути.

rmc-dropship-weapons-title = Консоль управления вооружением
rmc-dropship-weapons-main-screen-text =
    К.К.М.П.
    СУО (Система Управления Оружием)
    Версия 0.1
rmc-dropship-weapons-weapon-selected =
    { $weapon }
    БОЕПРИПАСЫ ОТСУТСТВУЮТ
rmc-dropship-weapons-weapon-selected-ammo =
    { $weapon }
    { $ammo }
    Снаряды: { $rounds } / { $maxRounds }
rmc-dropship-weapons-target-strike =
    ЗАХВАТ ЦЕЛИ
    
    Режим удара: { $mode }
    Конфиг. удара: { $weapon }
    Выбранная цель: { $target }
    Смещение: { $xOffset }, { $yOffset }
rmc-dropship-weapons-equip-weapon-ammo =
    { $weapon }
    { $rounds } { $rounds ->
        [one] снаряд
        [few] снаряда
       *[other] снарядов
    }
rmc-dropship-weapons-equip = СНАРЯДИТЬ
rmc-dropship-weapons-fire-mission = ОГНЕВАЯ ЗАДАЧА
rmc-dropship-weapons-target = ЦЕЛЬ
rmc-dropship-weapons-maps = КАРТЫ
rmc-dropship-weapons-cams = КАМЕРЫ
rmc-dropship-weapons-cancel = ОТМЕНА
rmc-dropship-weapons-exit = ВЫХОД
rmc-dropship-weapons-lock = БЛОКИРОВКА
rmc-dropship-weapons-clear = ОЧИСТИТЬ
rmc-dropship-weapons-enable = ВКЛ
rmc-dropship-weapons-disable = ВЫКЛ
rmc-dropship-weapons-deploy = РАЗВЕРНУТЬ
rmc-dropship-weapons-retract = СВЕРНУТЬ
rmc-dropship-weapons-auto-deploy = АВТОРАЗВЁРТЫВАНИЕ
rmc-dropship-weapons-offset-calibration = КАЛИБРОВКА СМЕЩЕНИЯ
rmc-dropship-weapons-offset-calibration-does-not-affect-direct-bombardment = Не влияет на прямую бомбардировку!
rmc-dropship-weapons-fire = ОГОНЬ
rmc-dropship-weapons-strike = УДАР
rmc-dropship-weapons-vector = ВЕКТОР
rmc-dropship-weapons-night-vision-on = ПНВ-ВКЛ
rmc-dropship-weapons-night-vision-off = ПНВ-ВЫКЛ
rmc-dropship-weapons-weapon = ОРУДИЕ
rmc-dropship-weapons-previous = ПРЕД
rmc-dropship-weapons-next = СЛЕД
rmc-dropship-weapons-fire-no-weapon = Орудие не выбрано.
rmc-dropship-weapons-fire-not-flying = Огонь возможен только в полёте.
rmc-dropship-weapons-fire-not-skilled = У вас нет квалификации для стрельбы из этого орудия!
rmc-dropship-weapons-fire-no-ammo = Боезапас { $weapon } исчерпан.
rmc-dropship-weapons-fire-cooldown = «{ $weapon }» только что выстрелило. Дождитесь охлаждения.
rmc-dropship-attached = Установлено: { $attachment }.
rmc-dropship-weapons-point-ammo = Заряжено: { $ammo }.
rmc-dropship-weapons-rounds-left = Осталось снарядов: { $current } из { $max }.
rmc-dropship-utility-activate-not-flying = Вспомогательные системы доступны только в полёте.
rmc-dropship-utility-not-flyby = Система «{ $utility }» доступна только во время пролёта над зоной.
rmc-dropship-utility-not-skilled = У вас нет квалификации для использования этой системы!
rmc-dropship-utility-cooldown = Система «{ $utility }» ещё не готова к повторному использованию.
rmc-dropship-flyby-no-skill = Вам не хватает навыка, чтобы выполнить пролёт над зоной.
rmc-dropship-fabricator-title = Фабрикатор компонентов
rmc-dropship-fabricator-points = Очки: { $points }
rmc-dropship-fabricator-equipment = [bold]Оборудование[/bold]
rmc-dropship-fabricator-ammo = [bold]Боеприпасы[/bold]
rmc-dropship-fabricator-fabricate = Создать ({ $cost })
rmc-dropship-fabricator-busy = Фабрикатор уже выполняет заказ.
rmc-dropship-firemission-warning = ЯРКИЕ ВСПЫШКИ В НЕБЕ НА { $direction }!
rmc-dropship-firemission-warning-above = ЗАЛП АРТИЛЛЕРИИ ОБРУШИВАЕТСЯ ПРЯМО НА ВАС!
rmc-dropship-paradrop-target-screen-text =
    HPU-1 Система десантирования
    { $hasTarget }
rmc-dropship-paradrop-target-screen-target-none =
    ЦЕЛЬ НЕ ЗАХВАЧЕНА.
    Десантирование недоступно.
rmc-dropship-paradrop-target-screen-target-targeting =
    ЗАХВАТ: { $dropTarget }.
    Десантирование доступно.
rmc-dropship-paradrop-lock-no-target = Цель не выбрана.
rmc-dropship-paradrop-lock-target-not-flying = Модуль десантирования доступен только в полёте.
rmc-dropship-medevac-system-screen-text = RMU-4M — система медэвакуации
rmc-dropship-fulton-system-screen-text = RMU-19 — система эвакуации «Фултон»
rmc-dropship-paradrop-failed = Страховочные ремни заклинило. Вы не можете спрыгнуть!
rmc-dropship-locked = Доступ к управлению заблокирован на { $minutes } мин.
rmc-dropship-locked-out = Шаттл не отвечает. Повторите попытку через { $minutes } мин.
rmc-dropship-locked-out-bypass = Вы частично обошли протоколы блокировки! Продолжайте!
rmc-dropship-locked-out-bypass-complete = Блокировка успешно снята!
rmc-dropship-equipment-deployer-text = { $deployName }
rmc-dropship-equipment-deployer-health = Состояние: { $status }
rmc-dropship-equipment-deployer-ammo = Боезапас: { $ammoCount } / { $totalAmmoCount }
rmc-dropship-equipment-deployer-status = Положение оборудования: { $deployed }
rmc-dropship-equipment-deployer-auto-deploy = Авторазвёртывание: { $autoDeploy }
rmc-dropship-equipment-enabled = ВКЛЮЧЕНО
rmc-dropship-equipment-disabled = ВЫКЛЮЧЕНО
rmc-dropship-equipment-deployed = РАЗВЁРНУТО
rmc-dropship-equipment-undeployed = СВЕРНУТО
rmc-dropship-equipment-operational = ИСПРАВНО
rmc-dropship-equipment-damaged = ПОВРЕЖДЕНО
rmc-dropship-equipment-destroyed = УНИЧТОЖЕНО
rmc-dropship-launch-bay-screen-text = LAG-14 Внутренняя пусковая установка турелей
rmc-dropship-launch-bay-screen-text-loaded =
    LAG-14 Внутренняя пусковая установка турелей
    
    Загружено: { $loaded }
    
    Боеприпасы: { $current } / { $max }
rmc-dropship-launch-alarm-xeno-shutdown = Мы кромсаем { $console }, заставляя его замолкнуть!

rmc-dropship-autopilot-enabled = Автопилот десантного корабля включён.
rmc-dropship-autopilot-disabled = Автопилот десантного корабля отключён.
rmc-dropship-autopilot-error-occupied = Выбранная зона посадки занята.
rmc-dropship-autopilot-status-detail-hangar-occupied = Выбранный ангар занят.
rmc-dropship-autopilot-status-detail-select-lz = Выберите подходящую зону посадки на планете.
rmc-dropship-autopilot-status-detail-lz-occupied = Выбранная зона посадки занята.
rmc-dropship-remote-on-way = Десантный корабль уже в пути.
rmc-dropship-remote-route-not-set = Не задан
rmc-dropship-remote-ui-flight-status = Выбранный корабль
rmc-dropship-remote-ui-mode = Режим
rmc-dropship-remote-ui-enable = Включить автопилот
rmc-dropship-remote-ui-from = Ангар маршрута: { $hangar }
rmc-dropship-remote-ui-autopilot-status = Автопилот: { $status } · { $details }
rmc-dropship-remote-ui-autopilot-status-simple = Автопилот: { $status }

rmc-dropship-weapons-view = ПРОСМОТР
rmc-dropship-weapons-edit = ИЗМЕНИТЬ
rmc-dropship-weapons-delete = УДАЛИТЬ
rmc-dropship-weapons-quick = БЫСТРЫЙ
rmc-dropship-weapons-target-mode-quick = БЫСТРЫЙ
rmc-dropship-weapons-target-mode-standard = ОБЫЧНЫЙ
rmc-dropship-fabricator-current = [bold]В работе:[/bold] { $item }
rmc-dropship-fabricator-idle = [bold]В работе:[/bold] нет заказов
rmc-dropship-fabricator-queue = [bold]Очередь:[/bold] { $count }/{ $max }
rmc-dropship-fabricator-queue-empty = В очереди нет заказов.
rmc-dropship-fabricator-queue-entry = { $position }. { $item } ({ $cost } очк.)
rmc-dropship-fabricator-cancel = Отменить
rmc-dropship-fabricator-queue-full = Очередь фабрикатора деталей заполнена.
rmc-dropship-fabricator-insufficient-points = Для изготовления не хватает очков.
rmc-dropship-firemission-warning-early = СЛЫШЕН РЁВ ДЕСАНТНОГО КОРАБЛЯ. ОН ГОТОВИТСЯ ОТКРЫТЬ ОГОНЬ ПО ВАШЕЙ ЗОНЕ!
rmc-dropship-firemission-warning-early-above = { rmc-dropship-firemission-warning-early }
rmc-dropship-firemission-invalid-value-admin-announcement = Игрок { $player } попытался задать параметр огневой задачи, который недоступен в обычной игре.
rmc-dropship-firemission-vector-North = СЕВЕР
rmc-dropship-firemission-vector-East = ВОСТОК
rmc-dropship-firemission-vector-South = ЮГ
rmc-dropship-firemission-vector-West = ЗАПАД
rmc-dropship-firemission-started = Начато выполнение огневой задачи!
rmc-dropship-firemission-cooldown = Огневая задача ещё выполняется.
rmc-dropship-firemission-edit = Выберите орудие.
rmc-dropship-firemission-invalid-ammo = Боеприпасы «{ $ammo }» нельзя использовать для этой огневой задачи.

rmc-dropship-terminal-xeno-clueless = { rmc-dropship-terminal-clueless }
rmc-dropship-terminal-no-nearby-destinations = { rmc-dropship-no-destinations-nearby }
rmc-dropship-terminal-dropship-inbound = { rmc-dropship-already-incoming }
rmc-dropship-terminal-dropship-present = { rmc-dropship-already-here }
rmc-dropship-terminal-not-primary = { rmc-dropship-not-primary-shuttle }
rmc-dropship-terminal-call-down-success = { rmc-dropship-call-to-location }
rmc-dropship-terminal-no-available-dropships = { rmc-dropship-none-available }
rmc-dropship-terminal-unknown-location = ???
rmc-dropship-terminal-remote-control-disabled = { rmc-dropship-no-remote-control }
rmc-dropship-terminal-dropship-busy = { rmc-dropship-busy }
rmc-dropship-terminal-dropship-routed = { rmc-dropship-now-on-its-way }
rmc-dropship-destination-unavailable = Пункт назначения больше недоступен.
rmc-dropship-planetside-only = Этот шаттл может летать только в зоны посадки на планете.
rmc-dropship-destination-reserved = Эта зона зарезервирована для шаттлов со специальным допуском.
rmc-dropship-destination-not-configured = Эта зона не принимает шаттлы со специальным допуском.
rmc-dropship-destination-invalid-class = Эта зона не принимает шаттлы данного класса.
rmc-dropship-destination-invalid-tags = Шаттл не соответствует требованиям этой зоны посадки.
rmc-dropship-destination-blocked-tags = Для этого шаттла посадка в данной зоне запрещена.
rmc-dropship-destination-occupied = Место посадки занято.
rmc-dropship-destination-obstructed = Зона посадки перекрыта сооружением.
rmc-dropship-invalid-docking-footprint = Для этого шаттла не заданы допустимые габариты стыковки.
rmc-dropship-no-compatible-docking-port = Нет подходящего стыковочного узла.
rmc-dropship-clearance-port = Слева не хватает места для посадки. Нужно: { $shuttleSize }. Доступно: { $destinationSize }.
rmc-dropship-clearance-starboard = Справа не хватает места для посадки. Нужно: { $shuttleSize }. Доступно: { $destinationSize }.
rmc-dropship-clearance-aft = За кормой не хватает места для посадки. Нужно: { $shuttleSize }. Доступно: { $destinationSize }.
rmc-dropship-clearance-forward = Перед носом не хватает места для посадки. Нужно: { $shuttleSize }. Доступно: { $destinationSize }.
rmc-dropship-launch-bay-fire-not-flying = Оборудование можно сбрасывать только в полёте.
