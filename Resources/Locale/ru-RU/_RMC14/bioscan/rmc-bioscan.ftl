rmc-bioscan-ares-announcement = [color=white][font size=16][bold]АРЕС v3.2 Статус биосканирования[/bold][/font][/color][color=red][font size=14][bold]
    { $message }[/bold][/font][/color]
rmc-bioscan-ares =
    Биосканирование завершено.
    
    Датчики показывают { $shipUncontained ->
        [0] отсутствие
       *[other] { $shipUncontained }
    } { $shipUncontained ->
        [0] сигнатур неизвестных форм жизни
        [1] сигнатуру неизвестной формы жизни
        [few] сигнатуры неизвестных форм жизни
       *[other] сигнатур неизвестных форм жизни
    } на борту корабля{ $shipLocation ->
        [none] { "" }
       *[other] , в том числе около отсека { $shipLocation },
    } и { $onPlanet ->
        [0] отсутствие
       *[other] примерно { $onPlanet }
    } { $onPlanet ->
        [0] сигнатур
        [1] сигнатуру
        [few] сигнатуры
       *[other] сигнатур
    } в зоне боевых действий{ $planetLocation ->
        [none] .
       *[other] , в том числе около { $planetLocation }
    }
rmc-bioscan-xeno-announcement = [color=#318850][font size=14][bold]Королева-мать достигает вашего сознания из далёких миров.
    { $message }[/bold][/font][/color]
rmc-bioscan-xeno =
    Моим детям и их королеве. В металлическом улье я { $onShip ->
        [0] не чувствую ни одного носителя
        [one] чувствую примерно { $onShip } носителя
       *[other] чувствую примерно { $onShip } носителей
    }{ $shipLocation ->
        [none] .
       *[other] , в том числе рядом с местом «{ $shipLocation }».
    } На планете я { $onPlanet ->
        [0] не чувствую ни одного носителя
        [one] чувствую { $onPlanet } носителя
       *[other] чувствую { $onPlanet } носителей
    }{ $planetLocation ->
        [none] .
       *[other] , в том числе рядом с местом «{ $planetLocation }».
    }
