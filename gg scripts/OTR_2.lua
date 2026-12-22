function menu()
  local t = gg.choice({
    "Нитро",
    "бесплатные карт-паки",
    "много всего",
    "добавить нитро починки",
    "Цвет интерфейса",
    "PlayerList хаки",
    "Гравитация",
    "Секретные машины",
    "Изменение ника",
    "Прицепы/Машины",
    "Груз (Zed/Hercules)",
    "Выход из машины",
    "Открыть машины",
    "Большой уровень",
    "Летающая яхта",
    "Информация о скрипте",
    "Выход"
  },nil, "Мой скрипт")
  if t == nil then return end
  if t == 1 then Nitro() end
  if t == 2 then Free_card_pack() end
  if t == 3 then NitroMenu() end
  if t == 4 then Add_Nitro_Repair() end
  if t == 5 then ColorMenu() end
  if t == 6 then PlayerMenu() end
  if t == 7 then GravityMenu() end
  if t == 8 then Secret_cars() end
  if t == 9 then Change_Nick() end
  if t == 10 then TrailerMenu() end
  if t == 11 then CargoMenu() end
  if t == 12 then ExitCarMenu() end
  if t == 13 then CarUnlock() end
  if t == 14 then LVL() end
  if t == 15 then Fly() end
  if t == 16 then InfoScript() end
  if t == 17 then os.exit() end
end

function Nitro()

  local t = gg.choice({
    "Убрать кд нитро",
    "Изменение времени",
    "Убрать время после пересечения границы карты",
    "Назад"
  }, nil, "Выбери что надо")
  if t == nil then return end
  if t == 1 then SearchNew() end
  if t == 2 then Time() end
  if t == 3 then Respawn() end
end

function SearchNew()

  gg.clearResults()
  gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
  gg.searchNumber("2;30::5", gg.TYPE_FLOAT)

  local r = gg.getResults(2)

  if #r == 2 then
    r[1].value = "-0.2"
    r[1].freeze = true

    r[2].value = "-0.30"
    r[2].freeze = true
    gg.addListItems(r)

    r[1].address = r[1].address - 4
    r[1].value = "0"
    r[1].freeze = true

    r[2].address = r[2].address - 12
    r[2].value = "0"
    r[2].freeze = true
    gg.addListItems(r)
    gg.toast("Готово")
 else
    gg.toast("Не найдено")
end
end

function Time()

  local t = gg.choice({
    "Изменить куда идёт время",
    "12 AM",
    "1 AM",
    "2 AM",
    "3 AM",
    "4 AM",
    "5 AM",
    "6 AM",
    "7 AM",
    "8 AM",
    "9 AM",
    "10 AM",
    "11 AM",
    "12 PM",
    "1 PM",
    "2 PM",
    "3 PM",
    "4 PM",
    "5 PM",
    "6 PM",
    "7 PM",
    "8 PM",
    "9 PM",
    "10 PM",
    "11PM",
    "12 AM",
    "-1 AM",
    "-2 AM",
    "-3 AM",
    "-4 AM",
    "-5 AM",
    "-6 AM",
    "-7 AM",
    "-8 AM",
    "-9 AM",
    "-10 AM",
    "-11 AM",
    "-12 PM",
    "-1 PM",
    "-2 PM",
    "-3 PM",
    "-4 PM",
    "-5 PM",
    "-6 PM",
    "-7 PM",
    "-8 PM",
    "-9 PM",
    "-10 PM",
    "-11PM",
    "Назад"
  }, nil, "Выбери время")

  if t == nil then return end

  if t == 1 then

    local t = gg.choice({
      "Как обычно",
      "В минус",
      "Стоит на месте",
      "Назад"
    }, nil, "Выбери что сделать")

    if t == nil then return end

    if t >= 1 and t <= 3 then

      local timespeed = ""

      if t == 1 then timespeed = "24" end
      if t == 2 then timespeed = "-24" end
      if t == 3 then timespeed = "0" end

     gg.clearResults()
     gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
     gg.searchNumber("-0.2;-0.30::5", gg.TYPE_FLOAT)

     local r = gg.getResults(10000)
     if #r == 0 then
      gg.toast("Не найдено, убери перезарядку нитро если не убрал")
      return
   end

     gg.refineNumber("-0.2", gg.TYPE_FLOAT)

     local t = gg.getResults(10000)

     local list = {}
     for i, v in ipairs(t) do
       table.insert(list, {
        address = v.address + 812,
        flags = gg.TYPE_FLOAT,
        value = timespeed,
        freeze = true
    })
 end

gg.setValues(list)
gg.addListItems(list)
gg.toast("Готово")
end
end

  if t >= 2 and t <= 49 then

  local times, offset = "", ""

  if t == 2 then times, offset = "63", "800" end
  if t == 3 then times, offset = "3712", "800" end
  if t == 4 then times, offset = "7361", "800" end
  if t == 5 then times, offset = "10875", "800" end
  if t == 6 then times, offset = "14479", "800" end
  if t == 7 then times, offset = "18129", "800" end
  if t == 8 then times, offset = "21638", "800" end
  if t == 9 then times, offset = "25230", "800" end
  if t == 10 then times, offset = "28860", "800" end
  if t == 11 then times, offset = "32432", "800" end
  if t == 12 then times, offset = "36038", "800" end
  if t == 13 then times, offset = "39653", "800" end
  if t == 14 then times, offset = "43234", "800" end
  if t == 15 then times, offset = "46860", "800" end
  if t == 16 then times, offset = "50456", "800" end
  if t == 17 then times, offset = "54016", "800" end
  if t == 18 then times, offset = "57657", "800" end
  if t == 19 then times, offset = "61255", "800" end
  if t == 20 then times, offset = "64890", "800" end
  if t == 21 then times, offset = "68453", "800" end
  if t == 22 then times, offset = "72050", "800" end
  if t == 23 then times, offset = "75648", "800" end
  if t == 24 then times, offset = "79339", "800" end
  if t == 25 then times, offset = "82882", "800" end
  if t == 26 then times, offset = "63", "800" end
  if t == 27 then times, offset = "-3712", "800" end
  if t == 28 then times, offset = "-7361", "800" end
  if t == 29 then times, offset = "-10875", "800" end
  if t == 30 then times, offset = "-14479", "800" end
  if t == 31 then times, offset = "-18129", "800" end
  if t == 32 then times, offset = "-21638", "800" end
  if t == 33 then times, offset = "-25230", "800" end
  if t == 34 then times, offset = "-28860", "800" end
  if t == 35 then times, offset = "-32432", "800" end
  if t == 36 then times, offset = "-36038", "800" end
  if t == 37 then times, offset = "-39653", "800" end
  if t == 38 then times, offset = "-43234", "800" end
  if t == 39 then times, offset = "-46860", "800" end
  if t == 40 then times, offset = "-50456", "800" end
  if t == 41 then times, offset = "-54016", "800" end
  if t == 42 then times, offset = "-57657", "800" end
  if t == 43 then times, offset = "-61255", "800" end
  if t == 44 then times, offset = "-64890", "800" end
  if t == 45 then times, offset = "-68453", "800" end
  if t == 46 then times, offset = "-72050", "800" end
  if t == 47 then times, offset = "-75648", "800" end
  if t == 48 then times, offset = "-79339", "800" end
  if t == 49 then times, offset = "-82882", "800" end

  gg.clearResults()
  gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
  gg.searchNumber("-0.2;-0.30::5", gg.TYPE_FLOAT)

  local r = gg.getResults(10000)
  if #r == 0 then
   gg.toast("Не найдено, убери перезарядку нитро если не убрал")
   return
end

  gg.refineNumber("-0.2", gg.TYPE_FLOAT)

  local t = gg.getResults(10000)

  local list = {}
  for i, v in ipairs(t) do
    table.insert(list, {
      address = v.address + offset,
      flags = gg.TYPE_FLOAT,
      value = times
    })
end

gg.setValues(list)
gg.toast("Готово")
end
end

function Respawn()

  gg.clearResults()
  gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
  gg.searchNumber("-0.2;-0.30::5", gg.TYPE_FLOAT)

  local r = gg.getResults(10000)
  if #r == 0 then
   gg.toast("Не найдено, убери перезарядку нитро если не убрал")
   return
end

  gg.refineNumber("-0.2", gg.TYPE_FLOAT)

  local t = gg.getResults(10000)

  local list = {}
  for i, v in ipairs(t) do
    table.insert(list, {
      address = v.address + 252,
      flags = gg.TYPE_FLOAT,
      value = 0,
      freeze = true
    })
end

gg.setValues(list)
gg.addListItems(list)
gg.toast("Готово")
end

function Free_card_pack()
  gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
  gg.searchNumber("7500;15000;35000;30;60;140::21", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
  gg.processResume()

  local t = gg.getResults(100000)

  gg.editAll("0", gg.TYPE_DWORD)
  gg.processResume()

  gg.toast ("готово")
end

function NitroMenu()

  local t = gg.choice({
    "Найти нитро",
    "Много всего №1",
    "Много всего №2",
    "Много всего №3",
    "Много всего №4",
    "Много всего №5",
    "Много всего №6",
    "Назад"
}, nil, "Нитро меню")

if t == nil then return end

if t == 1 then
 local input = gg.prompt({"Введи количество нитро"}, nil, {"number"})
 if input == nil then return end

 gg.clearResults()
 gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
 gg.searchNumber(input[1], gg.TYPE_DWORD)
 gg.toast("Теперь потрать нитро и снова открой меню")
end

if t == 2 then
 local t = gg.getResults(10)
 if #t == 0 then
gg.toast("Сначала найди нитро")
return end

 local list = {}
 for i, v in ipairs(t) do
   table.insert(list, {
     address = v.address + 4,
     flags = gg.TYPE_DWORD,
     value = 10,
     freeze = true
   })
end

gg.addListItems(list)
gg.toast("№1 готово")
end

if t == 3 then
 local t = gg.getResults(10)
 if #t == 0 then
gg.toast("Сначала найди нитро")
return end

 local list = {}
 for i, v in ipairs(t) do
   table.insert(list, {
     address = v.address + 8,
     flags = gg.TYPE_DWORD,
     value = 10,
     freeze = true
   })
end

gg.addListItems(list)
gg.toast("№2 готово")
end

if t == 4 then
 local t = gg.getResults(10)
 if #t == 0 then
gg.toast("Сначала найди нитро")
return end

 local list = {}
 for i, v in ipairs(t) do
   table.insert(list, {
     address = v.address + 10,
     flags = gg.TYPE_DWORD,
     value = 10,
     freeze = true
   })
end

gg.addListItems(list)
gg.toast("№3 готово")
end

if t == 5 then
 local t = gg.getResults(10)
 if #t == 0 then
gg.toast("Сначала найди нитро")
return end

 local list = {}
 for i, v in ipairs(t) do
   table.insert(list, {
     address = v.address + 14,
     flags = gg.TYPE_DWORD,
     value = 10,
     freeze = true
   })
end

gg.addListItems(list)
gg.toast("№4 готово")
end

if t == 6 then
 local t = gg.getResults(10)
 if #t == 0 then
gg.toast("Сначала найди нитро")
return end

 local list = {}
 for i, v in ipairs(t) do
   table.insert(list, {
     address = v.address + 18,
     flags = gg.TYPE_DWORD,
     value = 10,
     freeze = true
   })
end

gg.addListItems(list)
gg.toast("№5 готово")
end

if t == 7 then
 local t = gg.getResults(10)
 if #t == 0 then
gg.toast("Сначала найди нитро")
return end

 local list = {}
 for i, v in ipairs(t) do
   table.insert(list, {
     address = v.address + 20,
     flags = gg.TYPE_DWORD,
     value = 10,
     freeze = true
   })
end

gg.addListItems(list)
gg.toast("№6 готово")
end

end 

function Add_Nitro_Repair()

  local input = gg.prompt({
    "Введи число починок",
    "Введи число нитро"
  }, nil, {"number", "number"})

  if input == nil then return end

  local search = input[1] .. ";" .. input[2] .. "::5"

  gg.clearResults()
  gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
  gg.searchNumber(search, gg.TYPE_DWORD)

  local r = gg.getResults(100)
  if #r == 0 then
   gg.toast("Ничего не найдено")
   return
end

  gg.toast("Найдено, теперь введи сколько хочешь")

  local set = gg.prompt({"Сколько хочешь?"}, nil, {"number"})
  if set == nil then return end

  gg.editAll(set[1], gg.TYPE_DWORD)

  gg.toast("Готово")

end

function ColorMenu()

  local t = gg.choice({
    "🔍Найти цвета",
    "🔴Красный",
    "🟢Зеленый",
    "🔵Синий",
    "🟡Желтый",
    "🟣Фиолет",
    "⚫Чёрный",
    "⚪Белый",
    "♻️Стандарт",
    "Назад"
  }, nil, "Цвет интерфейса")

  if t == nil then return end

  if t == 1 then
   gg.clearResults()

    gg.setRanges(gg.REGION_CODE_APP)
    gg.searchNumber("2;2;2::9" , gg.TYPE_FLOAT)
    gg.toast ("Цвета найдены")
  end

  if t >= 2 and t <= 9 then

  local r = gg.getResults(10)
  if #r == 0 then
   gg.toast("Сначало нажми 'Найти цвета'")
   return
end

   local color = ""

if t == 2 then color = "255;0;0" end
if t == 3 then color = "0;255;0" end
if t == 4 then color = "0;0;255" end
if t == 5 then color = "255;255;0" end
if t == 6 then color = "255;0;255" end
if t == 7 then color = "0;0;0" end
if t == 8 then color = "255;255;255" end
if t == 9 then color = "2;2;2" end

gg.editAll(color, gg.TYPE_FLOAT)
gg.toast("Цвет изменён")

   end

end

function PlayerMenu()

  local t = gg.choice({
    "🔍Найти значения",
    "👻Призрак",
    "🚗Неподвижность",
    "♻️Стандарт",
    "Назад"
}, nil, "PlayersList")

if t == nil then return end

if t == 1 then
 gg.clearResults()
 gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
 gg.searchNumber("8", gg.TYPE_DWORD)

 gg.toast("Зайди в PlayersList")
 gg.sleep(5000)

 gg.refineNumber("14", gg.TYPE_DWORD)
 gg.toast("Выйди из PlayersList")
 gg.sleep(5000)

 gg.refineNumber("8", gg.TYPE_DWORD)
 gg.toast("Снова зайди")
 gg.sleep(5000)

 gg.refineNumber("14", gg.TYPE_DWORD)
 gg.toast("Снова выйди")
 gg.sleep(5000)

 gg.refineNumber("8", gg.TYPE_DWORD)

 local r = gg.getResults(10)
 if #r == 0 then
  gg.toast("Не найдено")
  return
end

gg.toast("Готово, теперь выбирай режим")
end

if t >=2 and t <= 4 then
 local r = gg.getResults(10)
 if #r == 0 then
  gg.toast("Сначала нажми 'Найти значения'")
  return
end
end

if t == 2 then
 gg.editAll("4", gg.TYPE_DWORD)
 gg.toast("Призрак включен")
end

if t == 3 then
 gg.editAll("2", gg.TYPE_DWORD)
 gg.toast("Неподвижность включена")
end

if t == 4 then
 gg.editAll("8", gg.TYPE_DWORD)
 gg.toast("Стандарт восстановлен")
end

end

function GravityMenu()

  local t = gg.choice({
    "🔍Найти гравитацию",
    "🌙Лунная",
    "🪶Слабая",
    "🌍Стандарт",
    "🪨Сильная",
    "🚀Антигравитация",
    "Назад"
}, nil, "Гравитация")

if t == nil then return end

if t == 1 then
 gg.clearResults()

    gg.setRanges(gg.REGION_CODE_APP)
    gg.searchNumber("-12.5", gg.TYPE_FLOAT)
    gg.toast("Гравитация найдена")
 end

if t >= 2 and t <= 6 then
  local r = gg.getResults(10)
  if #r == 0 then
   gg.toast("Сначала нажми 'Найти гравитацию'")
   return
end
end

if t == 2 then gg.editAll("-3", gg.TYPE_FLOAT) end
if t == 3 then gg.editAll("-6", gg.TYPE_FLOAT) end
if t == 4 then gg.editAll("-12.5", gg.TYPE_FLOAT) end
if t == 5 then gg.editAll("-20", gg.TYPE_FLOAT) end
if t == 6 then gg.editAll("5", gg.TYPE_FLOAT) end

if t >= 2 and t <= 6 then
 gg.toast("Гравитация изменена")
end

end

function Secret_cars()

gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("101;0;10;0;25000::17", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("71;0;10;10;25000", gg.TYPE_DWORD)
gg.processResume()

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("102;0;10;0;25000::17", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("72;0;10;10;25000", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("103;0;10;0;25000::17", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("73;0;10;10;25000", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("104;0;10;0;25000::17", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("74;0;10;10;25000", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("110;5;650;0;25000::17", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("75;5;650;650;25000", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("111;5;650;0;25000::17", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("76;5;650;650;25000", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("113;3;600;0;25000::17", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("77;3;600;600;25000", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("114;5;1;0;25000::17", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("78;5;1;1;25000", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("115;14;1;0;25000::17", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("79;14;1;1;25000", gg.TYPE_DWORD)
gg.processResume()

gg.toast("Возможно, Секретные машины открыты, но это не точно, использовать можно только в одиночном режиме")

end

function Change_Nick()

  local old = gg.prompt({"Введи текущий ник"}, nil, {"text"})
  if old == nil then return end

  local new = gg.prompt({
    "Введи новый ник\n⚠️Максимум 17 симловов!"
  }, nil, {"text"})

  if new == nil then return end

  gg.clearResults()
  gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
  gg.searchNumber(":" .. old[1], gg.TYPE_BYTE)

  local r = gg.getResults(100000)
  if #r == 0 then
   gg.toast("Ник не найден")
   return
end

gg.editAll(":" .. new[1], gg.TYPE_BYTE)

gg.toast("Ник изменён (может быть только локально)")

end

function TrailerMenu()

  local t = gg.choice({
    "Найти прицеп(10)",
    "Найти прицеп(15)",
    "Найти прицеп(23)",
    "Найти прицеп(maz)",
    "Найти прицеп(28 LEmaz)",
    "Найти прицеп(26)",

    "Прицеп 10 (стандарт)",
    "Прицеп 15 (стандарт)",
    "Прицеп 23 (стандарт)",
    "Прицеп maz (стандарт)",
    "Прицеп 28 LEmaz (стандарт)",
    "Прицеп 26 (стандарт)",
    "🚗Carry",
    "🚗Fury",
    "🚗Ranger",
    "🚗Karma",
    "🚗Payback",
    "🚗Buggy",
    "🚗Dustmaker",
    "🚗Stinger",
    "🚗Spitfire",
    "🚗Lionheart",
    "🚗Lionpaw",
    "🚗Mudbee",
    "🚗Iron maiden",
    "🚗Sweet dream",
    "🚗Caprice",
    "🚗Gepard",
    "🚗Defender",
    "🚗Jupiter",
    "🚗Inferno",
    "🚗Mercury",
    "🚗Meridian",
    "🚗Novara",
    "🚗Ranger og",
    "🚗Somerset",
    "🚗Moonwalker",
    "🚗Moon rover",
    "🚗Jazzy",
    "🚗Legende",
    "🚗Onyx",
    "🚗Rainbow",
    "🚗Vulcan",
    "🚗Hellfire",
    "🚗Carboon yeti",
    "🚗Golden yeti",
    "🚗Taurus",
    "🚗Hurricane",
    "🚗Typhoon",
    "🚗Union",
    "🚗Aeon",
    "🚗Icarus",
    "🚗Voltage",
    "🚗Peacemaker",
    "🚗Behemoth",
    "🚗Educator",
    "🚗Goliath",
    "🚗Tuky",
    "🚗Rusty",
    "🚗Poo mobile",

    "🚛Maximus",
    "🚛Thunder",
    "🚛Titan",
    "🚛Titanium",
    "🚛Dachshund",
    "🚛Hercules",

    "❌Icebreaker",

    "Назад"
}, nil, "Меню прицепов")

if t == nil then return end

if t == 1 then
 gg.clearResults()

gg.setRanges(gg.REGION_CODE_APP)

gg.searchNumber(":Trailer_small" , gg.TYPE_BYTE)
    gg.toast("Найден Trailer_small")
 end

 if t == 2 then
  gg.clearResults()

gg.setRanges(gg.REGION_CODE_APP)

gg.searchNumber(":Trailer_medium" , gg.TYPE_BYTE)
    gg.toast("Найден Trailer_medium")
 end

if t == 3 then
 gg.clearResults()

gg.setRanges(gg.REGION_CODE_APP)
    gg.searchNumber(":Trailer_big" , gg.TYPE_BYTE)
    gg.toast("Найден Trailer_big")
 end

 if t == 4 then
  gg.clearResults()

gg.setRanges(gg.REGION_CODE_APP)
    gg.searchNumber(":Trailer_maz" , gg.TYPE_BYTE)
    gg.toast("Найден Trailer_maz")
 end

 if t == 5 then
  gg.clearResults()

gg.setRanges(gg.REGION_CODE_APP)
    gg.searchNumber(":Trailer_LEmaz" , gg.TYPE_BYTE)
    gg.toast("Найден Trailer_LEmaz")
end

 if t == 6 then
  gg.clearResults()

gg.setRanges(gg.REGION_CODE_APP)
    gg.searchNumber(":Trailer_Icebreaker" , gg.TYPE_BYTE)
    gg.toast("Найден Trailer_Icebreaker")
end

 if t == 7 then
  local r = gg.getResults(100000)
  if #r == 0 then
   gg.toast("Сначала найди прицеп")
   return
end

gg.editAll(":Trailer_small", gg.TYPE_BYTE)
gg.toast("Прицеп 10 восстановлен")
end

if t == 8 then
 local r = gg.getResults(100000)
 if #r == 0 then
  gg.toast("Сначала найди прицеп")
  return
end

gg.editAll(":Trailer_medium", gg.TYPE_BYTE)
gg.toast("Прицеп 15 восстановлен")
end

if t == 9 then
 local r = gg.getResults(100000)
 if #r == 0 then
  gg.toast("Сначала найди прицеп")
  return
end

gg.editAll(":Trailer_big", gg.TYPE_BYTE)
gg.toast("Прицеп 23 восстановлен")
end

if t == 10 then
 local r = gg.getResults(100000)
 if #r == 0 then
  gg.toast("Сначала найди прицеп")
  return
end

gg.editAll(":Trailer_maz", gg.TYPE_BYTE)
gg.toast("Прицеп maz восстановлен")
end

if t == 11 then
 local r = gg.getResults(100000)
 if #r == 0 then
  gg.toast("Сначала найди прицеп")
  return
end

gg.editAll(":Trailer_LEmaz", gg.TYPE_BYTE)
gg.toast("Прицеп LEmaz восстановлен")
end

if t == 12 then
 local r = gg.getResults(100000)
 if #r == 0 then
  gg.toast("Сначала найди прицеп")
  return
end

gg.editAll(":Trailer_Icebreaker", gg.TYPE_BYTE)
gg.toast("Прицеп 26 восстановлен")
end

if t >= 13 and t <= 61 then

 local r = gg.getResults(100000)
 if #r == 0 then
  gg.toast("Сначала найди прицеп")
  return
end

local names = {

  "Carry",
  "Fury",
  "Ranger",
  "Karma",
  "Payback",
  "Buggy",
  "Dustmaker",
  "Stinger",
  "Spitfire",
  "Lionheart",
  "Lionpaw",
  "Mudbee",
  "Iron maiden",
  "Sweet dream",
  "Caprice",
  "Gepard",
  "Defender",
  "Jupiter",
  "Inferno",
  "Mercury",
  "Meridian",
  "Novara",
  "Ranger og",
  "Somerset",
  "Moonwalker",
  "Moon rover",
  "Jazzy",
  "Legende",
  "Onyx",
  "Rainbow",
  "Vulcan",
  "Hellfire",
  "Carboon yeti",
  "Golden yeti",
  "Taurus",
  "Hurricane",
  "Typhoon",
  "Union",
  "Aeon",
  "Icarus",
  "Voltage",
  "Peacemaker",
  "Behemoth",
  "Educator",
  "Goliath",
  "Tuky",
  "Rusty",
  "Poo mobile",

  "Maximus",
  "Thunder",
  "Titan",
  "Titanium",
  "Dachshund",
  "Hercules"
  }

  local index = t - 12
  local name = names[index]

  gg.editAll(":" .. name, gg.TYPE_BYTE)
  gg.toast(name .. " применён")
end

 if t == 62 then
 gg.toast("Не работает")
end

end

function CargoMenu()

  local t = gg.choice({
    "Поиск значения Zed (10)",
    "Поиск значения Hercules (28)",
    "Выбрать тип груза",
    "Выбрать количество/бесконечно",
    "Назад"
}, nil, "Груз меню")

if t == nil then return end

if t == 1 then
 gg.clearResults()
 gg.toast("Возьми груз")
 gg.sleep(5000)

 gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
 gg.searchNumber("10", gg.TYPE_DWORD)

 gg.toast("Выгрузи груз")
 gg.sleep(5000)
 gg.refineNumber("0", gg.TYPE_DWORD)

 gg.toast("Снова возьми груз")
 gg.sleep(5000)
 gg.refineNumber("10", gg.TYPE_DWORD)

 gg.toast("Снова выгрузи")
 gg.sleep(5000)
 gg.refineNumber("0", gg.TYPE_DWORD)

 gg.toast("Финальный раз возьми груз")
 gg.sleep(5000)
 gg.refineNumber("10", gg.TYPE_DWORD)

 gg.toast("Значение найдено")
end

if t == 2 then
 gg.clearResults()
 gg.toast("Возьми груз")
 gg.sleep(5000)

 gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
 gg.searchNumber("28", gg.TYPE_DWORD)

 gg.toast("Выгрузи груз")
 gg.sleep(5000)
 gg.refineNumber("0", gg.TYPE_DWORD)

 gg.toast("Снова возьми груз")
 gg.sleep(5000)
 gg.refineNumber("28", gg.TYPE_DWORD)

 gg.toast("Снова выгрузи")
 gg.sleep(5000)
 gg.refineNumber("0", gg.TYPE_DWORD)

 gg.toast("Финальный раз возьми груз")
 gg.sleep(5000)
 gg.refineNumber("28", gg.TYPE_DWORD)

 gg.toast("Значение найдено")
end

if t == 3 then
 local r = gg.getResults(10)
 if #r == 0 then
  gg.toast("Сначала найди значение")
  return
end

local type = gg.choice({
  "🪨 Камень",
  "🪵 Дерево",
  "⛓ Железо",
  "🌾 Сено",
  "🔒🪨 Камень (заморозка)",
  "🔒🪵 Дерево (заморозка)",
  "🔒⛓ Железо (заморозка)",
  "🔒🌾 Сено (заморозка)"
}, nil, "Тип груза")

if type == nil then return end

local val = 0
local freeze = false

if type == 1 then val = 3 end
if type == 2 then val = 1 end
if type == 3 then val = 8 end
if type == 4 then val = 2 end

if type == 5 then val = 3 freeze = true end
if type == 6 then val = 1 freeze = true end
if type == 7 then val = 8 freeze = true end
if type == 8 then val = 2 freeze = true end

local list = {}
for i, v in ipairs(r) do
  table.insert(list, {
    address = v.address - 4,
    flags = gg.TYPE_DWORD,
    value = val,
    freeze = freeze
  })
end

if freeze then
 gg.addListItems(list)
 gg.toast("Тип груза изменён + заморозка")
else
gg.setValues(list)
gg.toast("Тип груза изменён")
end

end

if t == 4 then
 local r = gg.getResults(10)
 if #r == 0 then
  gg.toast("Сначала найди значение")
  return
end

local mode = gg.choice({
  "Задать количество",
  "Бесконечно"
}, nil, "Количество")

if mode == nil then return end

if mode == 1 then
 local input = gg.prompt({
   "Введи количество (макс 255)"
 }, nil, {"number"})

 if input == nil then return end

 local list = {}
 for i, v in ipairs(r) do
   table.insert(list, {
     address = v.address,
     flags = gg.TYPE_DWORD,
     value = input[1]
   })
end

gg.setValues(list)
gg.toast("Количество изменено")
end

if mode == 2 then
 local list = {}
 for i, v in ipairs(r) do
   table.insert(list, {
     address = v.address,
     flags = gg.TYPE_DWORD,
     value = 255,
     freeze = true
   })
end

gg.addListItems(list)
gg.toast("Бесконечный груз включён")
end
end

end

function ExitCarMenu()

  local t = gg.choice({
    "Найти значение",
    "Выйти из машины",
    "Стандарт",
    "Назад"
  }, nil, "Выход из машины")

  if t == nil then return end

  if t == 1 then
   gg.clearResults()
   gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
   gg.searchNumber("6", gg.TYPE_DWORD)

   gg.toast("Создай сервер (30 сек)")
   gg.sleep(30000)

   gg.refineNumber("3", gg.TYPE_DWORD)

   gg.toast("Выйди из сервера (10 сек)")
   gg.sleep(10000)

   gg.refineNumber("6", gg.TYPE_DWORD)

   gg.toast("Снова создай сервер (30 сек)")
   gg.sleep(30000)

   gg.refineNumber("3", gg.TYPE_DWORD)

   gg.toast("Значение найдено")
end

if t >= 2 and t <= 3 then
 local r = gg.getResults(10)
 if #r == 0 then
  gg.toast("Сначала найди значение")
  return
end
end

if t == 2 then
 gg.editAll("6", gg.TYPE_DWORD)
 gg.toast("Теперь можешь выйти из машины")
end

if t == 3 then
 gg.editAll("3", gg.TYPE_DWORD)
 gg.toast("Стандарт восстановлен")
end

end

function CarUnlock()

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;65000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)
gg.processResume()
gg.processResume()

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;60000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)
gg.processResume()

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;55000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;50000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)
gg.processResume()

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;48000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;47000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)

gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;45000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)
gg.processResume()

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;45000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;44000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;43000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;42000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;40000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;37000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;35000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;32000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;30000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;28000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;25000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;20000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;18000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;15000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;10000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)

gg.clearResults()
gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("0;5000::9", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
gg.refineNumber("0", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("1", gg.TYPE_DWORD)
gg.processResume()

gg.toast("Готово, теперь ты можешь купить все машины")
end

function LVL()

  local t = gg.choice({
    "Поиск",
    "Выбрать уровень",
    "Назад"
  }, nil, "LVL hack")
  if t == nil then return end
  if t == 1 then Search1() end
  if t == 2 then LVL_HACK() end
end

function Search1()

  local input = gg.prompt({
    "Введи количество нитро"
  }, nil, {"number"})
  if input == nil then return end

  gg.clearResults()
  gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
  gg.searchNumber(input[1], gg.TYPE_DWORD)
  gg.toast("Потрать нитро, у тебя 35 сек")
  gg.sleep(35000)

  local input2 = gg.prompt({
    "Сколько стало?"
  }, nil, {"number"})

  gg.refineNumber(input2[1], gg.TYPE_DWORD)
  gg.toast("Потрать нитро, у тебя 35 сек")
  gg.sleep(35000)

  local input3 = gg.prompt({
    "Сколько стало?"
  }, nil, {"number"})

  gg.refineNumber(input3[1], gg.TYPE_DWORD)
  gg.toast("Потрать нитро, у тебя 35 сек")
  gg.sleep(35000)

  local input4 = gg.prompt({
    "Сколько стало?"
  }, nil, {"number"})

  gg.refineNumber(input4[1], gg.TYPE_DWORD)
  gg.toast("Готово, теперь выбирай себе уровень")

  r = gg.getResults(100000)

end

function LVL_HACK()

  local t = gg.choice({
    "Числа 1, 11, 111...",
    "Числа 2, 22, 222...",
    "Числа 3, 33, 333...",
    "Числа 4, 44, 444...",
    "Числа 5, 55, 555...",
    "Числа 6, 66, 666...",
    "Числа 7, 77, 777...",
    "Числа 8, 88, 888...",
    "Числа 9, 99, 999...",
    "Числа 10, 100, 1000...",
    "Разные числа типо 1234...",
    "Разные числа типо 9876...",
    "Разные числа типо 969696...",
    "Единицы тысяч",
    "Десятки тысяч",
    "Назад"
  }, nil, "Выбери группу чисел")
  if t == nil then return end
  if t == 1 then Number1() end
  if t == 2 then Number2() end
  if t == 3 then Number3() end
  if t == 4 then Number4() end
  if t == 5 then Number5() end
  if t == 6 then Number6() end
  if t == 7 then Number7() end
  if t == 8 then Number8() end
  if t == 9 then Number9() end
  if t == 10 then Number10() end
  if t == 11 then Number11() end
  if t == 12 then Number12() end
  if t == 13 then Number13() end
  if t == 14 then Number14() end
  if t == 15 then Number15() end
end

function Number1()

  local t = gg.choice({
    "1",
    "11",
    "111",
    "1111",
    "11111",
    "111111",
    "1111111",
    "11111111",
    "111111111",
    "1111111111",
    "Назад"
  }, nil, "Выбери желаемый уровень")

  if t == nil then return end

  if t >=1 and t <=10 then

  local textnumber = ""

  if t == 1 then textnumber = "561669300" end
  if t == 2 then textnumber = "561657012" end
  if t == 3 then textnumber = "561583284" end
  if t == 4 then textnumber = "559469748" end
  if t == 5 then textnumber = "560026801" end
  if t == 6 then textnumber = "560616578" end
  if t == 7 then textnumber = "559437482" end
  if t == 8 then textnumber = "569135493" end
  if t == 9 then textnumber = "669275993" end
  if t == 10 then textnumber = "1666470898" end

  local textnumbers = ""

  if t == 1 then textnumbers = "1" end
  if t == 2 then textnumbers = "11" end
  if t == 3 then textnumbers = "111" end
  if t == 4 then textnumbers = "1111" end
  if t == 5 then textnumbers = "11111" end
  if t == 6 then textnumbers = "111111" end
  if t == 7 then textnumbers = "1111111" end
  if t == 8 then textnumbers = "11111111" end
  if t == 9 then textnumbers = "111111111" end
  if t == 10 then textnumbers = "1111111111" end

  local list = {}
  for i, v in ipairs(r) do
    table.insert(list, {
      address = v.address + 400,
      flags = gg.TYPE_DWORD,
      value = textnumber,
      freeze = true
    })
 end

gg.addListItems(list)
gg.toast("Теперь у тебя уровень " .. textnumbers .. ", подними уровень,\n или поменяй мир чтоб значение обновилось")
end
end

function Number2()

  local t = gg.choice({
    "2",
    "22",
    "222",
    "2222",
    "22222",
    "222222",
    "2222222",
    "22222222",
    "222222222",
    "Назад"
  }, nil, "Выбери желаемый уровень")

  if t == nil then return end

  if t >=1 and t <=9 then

  local textnumber2 = ""

  if t == 1 then textnumber2 = "561675444" end
  if t == 2 then textnumber2 = "561700020" end
  if t == 3 then textnumber2 = "561814708" end
  if t == 4 then textnumber2 = "561978549" end
  if t == 5 then textnumber2 = "558636222" end
  if t == 6 then textnumber2 = "559553752" end
  if t == 7 then textnumber2 = "561911945" end
  if t == 8 then textnumber2 = "538320598" end
  if t == 9 then textnumber2 = "742792046" end

  local textnumbers2 = ""

  if t == 1 then textnumbers2 = "2" end
  if t == 2 then textnumbers2 = "22" end
  if t == 3 then textnumbers2 = "222" end
  if t == 4 then textnumbers2 = "2222" end
  if t == 5 then textnumbers2 = "22222" end
  if t == 6 then textnumbers2 = "222222" end
  if t == 7 then textnumbers2 = "2222222" end
  if t == 8 then textnumbers2 = "22222222" end
  if t == 9 then textnumbers2 = "222222222" end

  local list = {}
  for i, v in ipairs(r) do
    table.insert(list, {
      address = v.address + 400,
      flags = gg.TYPE_DWORD,
      value = textnumber2,
      freeze = true
    })
 end

gg.addListItems(list)
gg.toast("Теперь у тебя уровень " .. textnumbers2 .. ", подними уровень,\n или поменяй мир чтоб значение обновилось")
end
end

function Number3()

  local t = gg.choice({
    "3",
    "33",
    "333",
    "3333",
    "33333",
    "333333",
    "3333333",
    "33333333",
    "333333333",
    "Назад"
  }, nil, "Выбери желаемое число")

  if t == nil then return end

  if t >=1 and t <=9 then

  local textnumber3 = ""

  if t == 1 then textnumber3 = "561673396" end
  if t == 2 then textnumber3 = "561734836" end
  if t == 3 then textnumber3 = "560989364" end
  if t == 4 then textnumber3 = "559039669" end
  if t == 5 then textnumber3 = "560710820" end
  if t == 6 then textnumber3 = "558547990" end
  if t == 7 then textnumber3 = "559727343" end
  if t == 8 then textnumber3 = "548979488" end
  if t == 9 then textnumber3 = "849397628" end

  local textnumbers3 = ""

  if t == 1 then textnumbers3 = "3" end
  if t == 2 then textnumbers3 = "33" end
  if t == 3 then textnumbers3 = "333" end
  if t == 4 then textnumbers3 = "3333" end
  if t == 5 then textnumbers3 = "33333" end
  if t == 6 then textnumbers3 = "333333" end
  if t == 7 then textnumbers3 = "3333333" end
  if t == 8 then textnumbers3 = "33333333" end
  if t == 9 then textnumbers3 = "333333333" end

  local list = {}
  for i, v in ipairs(r) do
    table.insert(list, {
      address = v.address + 400,
      flags = gg.TYPE_DWORD,
      value = textnumber3,
      freeze = true
    })
 end

gg.addListItems(list)
gg.toast("Теперь у тебя уровень " .. textnumbers3 .. ", подними уровень,\n или поменяй мир чтоб значение обновилось")
end
end

function Number4()

  local t = gg.choice({
    "4",
    "44",
    "444",
    "4444",
    "44444",
    "444444",
    "4444444",
    "44444444",
    "444444444",
    "Назад"
  }, nil, "Выбери желаемое число")

  if t == nil then return end

  if t >=1 and t <=9 then

  local textnumber4 = ""

  if t == 1 then textnumber4 = "561663156" end
  if t == 2 then textnumber4 = "561712308" end
  if t == 3 then textnumber4 = "561482932" end
  if t == 4 then textnumber4 = "561024182" end
  if t == 5 then textnumber4 = "559320225" end
  if t == 6 then textnumber4 = "561679469" end
  if t == 7 then textnumber4 = "556960974" end
  if t == 8 then textnumber4 = "602048625" end
  if t == 9 then textnumber4 = "990022401" end

  local textnumbers4 = ""

  if t == 1 then textnumbers4 = "4" end
  if t == 2 then textnumbers4 = "44" end
  if t == 3 then textnumbers4 = "444" end
  if t == 4 then textnumbers4 = "4444" end
  if t == 5 then textnumbers4 = "44444" end
  if t == 6 then textnumbers4 = "444444" end
  if t == 7 then textnumbers4 = "4444444" end
  if t == 8 then textnumbers4 = "44444444" end
  if t == 9 then textnumbers4 = "444444444" end

  local list = {}
  for i, v in ipairs(r) do
    table.insert(list, {
      address = v.address + 400,
      flags = gg.TYPE_DWORD,
      value = textnumber4,
      freeze = true
    })
 end

gg.addListItems(list)
gg.toast("Теперь у тебя уровень " .. textnumbers4 .. ", подними уровень,\n или поменяй мир чтоб значение обновилось")
end
end

function Number5()

  local t = gg.choice({
    "5",
    "55",
    "555",
    "5555",
    "55555",
    "555555",
    "5555555",
    "55555555",
    "555555555",
    "Назад"
  }, nil, "Выбери желаемое число")

  if t == nil then return end

  if t >=1 and t <=9 then

  local textnumber5 = ""

  if t == 1 then textnumber5 = "561661108" end
  if t == 2 then textnumber5 = "561763508" end
  if t == 3 then textnumber5 = "560673972" end
  if t == 4 then textnumber5 = "559412406" end
  if t == 5 then textnumber5 = "561149103" end
  if t == 6 then textnumber5 = "560690619" end
  if t == 7 then textnumber5 = "554792492" end
  if t == 8 then textnumber5 = "571831618" end
  if t == 9 then textnumber5 = "7173911" end

  local textnumbers5 = ""

  if t == 1 then textnumbers5 = "5" end
  if t == 2 then textnumbers5 = "55" end
  if t == 3 then textnumbers5 = "555" end
  if t == 4 then textnumbers5 = "5555" end
  if t == 5 then textnumbers5 = "55555" end
  if t == 6 then textnumbers5 = "555555" end
  if t == 7 then textnumbers5 = "5555555" end
  if t == 8 then textnumbers5 = "55555555" end
  if t == 9 then textnumbers5 = "555555555" end

  local list = {}
  for i, v in ipairs(r) do
    table.insert(list, {
      address = v.address + 400,
      flags = gg.TYPE_DWORD,
      value = textnumber5,
      freeze = true
    })
 end

gg.addListItems(list)
gg.toast("Теперь у тебя уровень " .. textnumbers5 .. ", подними уровень,\n или поменяй мир чтоб значение обновилось")
end
end

function Number6()

  local t = gg.choice({
    "6",
    "66",
    "666",
    "6666",
    "66666",
    "666666",
    "6666666",
    "66666666",
    "666666666",
    "Назад",
  }, nil, "Выбери желаемое число")

  if t == nil then return end

  if t >=1 and t <=9 then

  local textnumber6 = ""

  if t == 1 then textnumber6 = "561667252" end
  if t == 2 then textnumber6 = "561544372" end
  if t == 3 then textnumber6 = "560905396" end
  if t == 4 then textnumber6 = "560610487" end
  if t == 5 then textnumber6 = "559496340" end
  if t == 6 then textnumber6 = "559627761" end
  if t == 7 then textnumber6 = "557266947" end
  if t == 8 then textnumber6 = "582957980" end
  if t == 9 then textnumber6 = "114244388" end

  local textnumbers6 = ""

  if t == 1 then textnumbers6 = "6" end
  if t == 2 then textnumbers6 = "66" end
  if t == 3 then textnumbers6 = "666" end
  if t == 4 then textnumbers6 = "6666" end
  if t == 5 then textnumbers6 = "66666" end
  if t == 6 then textnumbers6 = "666666" end
  if t == 7 then textnumbers6 = "6666666" end
  if t == 8 then textnumbers6 = "66666666" end
  if t == 9 then textnumbers6 = "666666666" end

  local list = {}
  for i, v in ipairs(r) do
    table.insert(list, {
      address = v.address + 400,
      flags = gg.TYPE_DWORD,
      value = textnumber6,
      freeze = true
    })
 end

gg.addListItems(list)
gg.toast("Теперь у тебя уровень " .. textnumbers6 .. ", подними уровень,\n или поменяй мир чтоб значение обновилось")
end
end

function Number7()

  local t = gg.choice({
    "7",
    "77",
    "777",
    "7777",
    "77777",
    "777777",
    "7777777",
    "77777777",
    "777777777",
    "Назад"
  }, nil, "Выбери желаемое число")

  if t == nil then return end

  if t >=1 and t <=9 then

  local textnumber7 = ""

  if t == 1 then textnumber7 = "561667252" end
  if t == 2 then textnumber7 = "561544372" end
  if t == 3 then textnumber7 = "560905396" end
  if t == 4 then textnumber7 = "560610487" end
  if t == 5 then textnumber7 = "559496340" end
  if t == 6 then textnumber7 = "559627761" end
  if t == 7 then textnumber7 = "557266947" end
  if t == 8 then textnumber7 = "582957980" end
  if t == 9 then textnumber7 = "114244388" end

  local textnumbers7 = ""

  if t == 1 then textnumbers7 = "7" end
  if t == 2 then textnumbers7 = "77" end
  if t == 3 then textnumbers7 = "777" end
  if t == 4 then textnumbers7 = "7777" end
  if t == 5 then textnumbers7 = "77777" end
  if t == 6 then textnumbers7 = "777777" end
  if t == 7 then textnumbers7 = "7777777" end
  if t == 8 then textnumbers7 = "77777777" end
  if t == 9 then textnumbers7 = "777777777" end

  local list = {}
  for i, v in ipairs(r) do
    table.insert(list, {
      address = v.address + 400,
      flags = gg.TYPE_DWORD,
      value = textnumber7,
      freeze = true
    })
 end

gg.addListItems(list)
gg.toast("Теперь у тебя уровень " .. textnumbers7 .. ", подними уровень,\n или поменяй мир чтоб значение обновилось")
end
end

function Number8()

  local t = gg.choice({
    "8",
    "88",
    "888",
    "8888",
    "88888",
    "888888",
    "8888888",
    "88888888",
    "888888888",
    "Назад"
  }, nil, "Выбери желаемое число")

  if t == nil then return end

  if t >=1 and t <=9 then

  local textnumber8 = ""

  if t == 1 then textnumber8 = "561654964" end
  if t == 2 then textnumber8 = "561556660" end
  if t == 3 then textnumber8 = "560049332" end
  if t == 4 then textnumber8 = "560966832" end
  if t == 5 then textnumber8 = "560180383" end
  if t == 6 then textnumber8 = "561753350" end
  if t == 7 then textnumber8 = "569093184" end
  if t == 8 then textnumber8 = "604745022" end
  if t == 9 then textnumber8 = "361475039" end

  local textnumbers8 = ""

  if t == 1 then textnumbers8 = "8" end
  if t == 2 then textnumbers8 = "88" end
  if t == 3 then textnumbers8 = "888" end
  if t == 4 then textnumbers8 = "8888" end
  if t == 5 then textnumbers8 = "88888" end
  if t == 6 then textnumbers8 = "888888" end
  if t == 7 then textnumbers8 = "8888888" end
  if t == 8 then textnumbers8 = "88888888" end
  if t == 9 then textnumbers8 = "888888888" end

  local list = {}
  for i, v in ipairs(r) do
    table.insert(list, {
      address = v.address + 400,
      flags = gg.TYPE_DWORD,
      value = textnumber8,
      freeze = true
    })
 end

gg.addListItems(list)
gg.toast("Теперь у тебя уровень " .. textnumbers8 .. ", подними уровень,\n или поменяй мир чтоб значение обновилось")
end
end

function Number9()

  local t = gg.choice({
    "9",
    "99",
    "999",
    "9999",
    "99999",
    "999999",
    "9999999",
    "99999999",
    "999999999",
    "Назад"
  }, nil, "Выбери желаемое число")

  if t == nil then return end

  if t >=1 and t <=9 then

  local textnumber9 = ""

  if t == 1 then textnumber9 = "561652916" end
  if t == 2 then textnumber9 = "561607860" end
  if t == 3 then textnumber9 = "560288948" end
  if t == 4 then textnumber9 = "557978800" end
  if t == 5 then textnumber9 = "558797956" end
  if t == 6 then textnumber9 = "560698716" end
  if t == 7 then textnumber9 = "566859686" end
  if t == 8 then textnumber9 = "616403464" end
  if t == 9 then textnumber9 = "452302829" end

  local textnumbers9 = ""

  if t == 1 then textnumbers9 = "9" end
  if t == 2 then textnumbers9 = "99" end
  if t == 3 then textnumbers9 = "999" end
  if t == 4 then textnumbers9 = "9999" end
  if t == 5 then textnumbers9 = "99999" end
  if t == 6 then textnumbers9 = "999999" end
  if t == 7 then textnumbers9 = "9999999" end
  if t == 8 then textnumbers9 = "99999999" end
  if t == 9 then textnumbers9 = "999999999" end

  local list = {}
  for i, v in ipairs(r) do
    table.insert(list, {
      address = v.address + 400,
      flags = gg.TYPE_DWORD,
      value = textnumber9,
      freeze = true
    })
 end

gg.addListItems(list)
gg.toast("Теперь у тебя уровень " .. textnumbers9 .. ", подними уровень,\n или поменяй мир чтоб значение обновилось")
end
end

function Number10()

  local t = gg.choice({
    "10",
    "100",
    "1000",
    "10000",
    "100000",
    "1000000",
    "10000000",
    "100000000",
    "1000000000",
    "Назад",
  }, nil, "Выбери желаемое число")

  if t == nil then return end

  if t >=1 and t <=9 then

  local textnumber10 = ""

  if t == 1 then textnumber10 = "561659060" end
  if t == 2 then textnumber10 = "561597620" end
  if t == 3 then textnumber10 = "560278708" end
  if t == 4 then textnumber10 = "558034096" end
  if t == 5 then textnumber10 = "558853252" end
  if t == 6 then textnumber10 = "560491868" end
  if t == 7 then textnumber10 = "567177126" end
  if t == 8 then textnumber10 = "615672328" end
  if t == 9 then textnumber10 = "451571693" end

  local textnumbers10 = ""

  if t == 1 then textnumbers10 = "10" end
  if t == 2 then textnumbers10 = "100" end
  if t == 3 then textnumbers10 = "1000" end
  if t == 4 then textnumbers10 = "10000" end
  if t == 5 then textnumbers10 = "100000" end
  if t == 6 then textnumbers10 = "1000000" end
  if t == 7 then textnumbers10 = "10000000" end
  if t == 8 then textnumbers10 = "100000000" end
  if t == 9 then textnumbers10 = "1000000000" end

  local list = {}
  for i, v in ipairs(r) do
    table.insert(list, {
      address = v.address + 400,
      flags = gg.TYPE_DWORD,
      value = textnumber10,
      freeze = true
    })
 end

gg.addListItems(list)
gg.toast("Теперь у тебя уровень " .. textnumbers10 .. ", подними уровень,\n или поменяй мир чтоб значение обновилось")
end
end

function Number11()

  local t = gg.choice({
    "123",
    "1234",
    "12345",
    "123456",
    "1234567",
    "12345678",
    "123456789",
    "1234567890",
    "Назад"
  }, nil, "Выбери желаемое число")
  if t == nil then return end
  if t == 1 then num92() end
  if t == 2 then num93() end
  if t == 3 then num94() end
  if t == 4 then num95() end
  if t == 5 then num96() end
  if t == 6 then num97() end
  if t == 7 then num98() end
  if t == 8 then num99() end

  if t == nil then return end

  if t >=1 and t <=8 then

  local textnumber11 = ""

  if t == 1 then textnumber11 = "561624244" end
  if t == 2 then textnumber11 = "559742132" end
  if t == 3 then textnumber11 = "561751218" end
  if t == 4 then textnumber11 = "560491656" end
  if t == 5 then textnumber11 = "558782190" end
  if t == 6 then textnumber11 = "569383736" end
  if t == 7 then textnumber11 = "638765005" end
  if t == 8 then textnumber11 = "1760362100" end

  local textnumbers11 = ""

  if t == 1 then textnumbers11 = "123" end
  if t == 2 then textnumbers11 = "1234" end
  if t == 3 then textnumbers11 = "12345" end
  if t == 4 then textnumbers11 = "123456" end
  if t == 5 then textnumbers11 = "1234567" end
  if t == 6 then textnumbers11 = "12345678" end
  if t == 7 then textnumbers11 = "123456789" end
  if t == 8 then textnumbers11 = "1234567890" end

  local list = {}
  for i, v in ipairs(r) do
    table.insert(list, {
      address = v.address + 400,
      flags = gg.TYPE_DWORD,
      value = textnumber11,
      freeze = true
    })
 end

gg.addListItems(list)
gg.toast("Теперь у тебя уровень " .. textnumbers11 .. ", подними уровень,\n или поменяй мир чтоб значение обновилось")
end
end

function Number12()

  local t = gg.choice({
    "9876",
    "98765",
    "987654",
    "9876543",
    "98765432",
    "987654321",
    "Назад"
  }, nil, "Выбери желаемое число")

  if t == nil then return end

  if t >=1 and t <=6 then

  local textnumber12 = ""

  if t == 1 then textnumber12 = "558812336" end
  if t == 2 then textnumber12 = "561251460" end
  if t == 3 then textnumber12 = "560618838" end
  if t == 4 then textnumber12 = "568039010" end
  if t == 5 then textnumber12 = "615098581" end
  if t == 6 then textnumber12 = "465561465" end

  local textnumbers12 = ""

  if t == 1 then textnumbers12 = "9876" end
  if t == 2 then textnumbers12 = "98765" end
  if t == 3 then textnumbers12 = "987654" end
  if t == 4 then textnumbers12 = "9876543" end
  if t == 5 then textnumbers12 = "98765432" end
  if t == 6 then textnumbers12 = "987654321" end

  local list = {}
  for i, v in ipairs(r) do
    table.insert(list, {
      address = v.address + 400,
      flags = gg.TYPE_DWORD,
      value = textnumber12,
      freeze = true
    })
 end

gg.addListItems(list)
gg.toast("Теперь у тебя уровень " .. textnumbers12 .. ", подними уровень,\n или поменяй мир чтоб значение обновилось")
end
end

function Number13()

  local t = gg.choice({
    "6969",
    "696969",
    "69696969",
    "9696",
    "969696",
    "96969696",
    "6767",
    "676767",
    "67676767",
    "Назад"
  }, nil, "Выбери желаемое число")

  if t == nil then return end

  if t >=1 and t <=9 then

  local textnumber13 = ""

  if t == 1 then textnumber13 = "560178359" end
  if t == 2 then textnumber13 = "560866784" end
  if t == 3 then textnumber13 = "626270299" end
  if t == 4 then textnumber13 = "559246512" end
  if t == 5 then textnumber13 = "560295277" end
  if t == 6 then textnumber13 = "614820928" end
  if t == 7 then textnumber13 = "560534711" end
  if t == 8 then textnumber13 = "560371198" end
  if t == 9 then textnumber13 = "627611041" end

  local textnumbers13 = ""

  if t == 1 then textnumbers13 = "6969" end
  if t == 2 then textnumbers13 = "696969" end
  if t == 3 then textnumbers13 = "69696969" end
  if t == 4 then textnumbers13 = "9696" end
  if t == 5 then textnumbers13 = "969696" end
  if t == 6 then textnumbers13 = "96969696" end
  if t == 7 then textnumbers13 = "6767" end
  if t == 8 then textnumbers13 = "676767" end
  if t == 9 then textnumbers13 = "67676767" end

  local list = {}
  for i, v in ipairs(r) do
    table.insert(list, {
      address = v.address + 400,
      flags = gg.TYPE_DWORD,
      value = textnumber13,
      freeze = true
    })
 end

gg.addListItems(list)
gg.toast("Теперь у тебя уровень " .. textnumbers13 .. ", подними уровень,\n или поменяй мир чтоб значение обновилось")
end
end

function Number14()

  local t = gg.choice({
    "1000",
    "2000",
    "3000",
    "4000",
    "5000",
    "6000",
    "7000",
    "8000",
    "9000",
    "Назад"
  }, nil, "Выбери желаемое число")

  if t == nil then return end

  if t >=1 and t <=9 then

  local textnumber14 = ""

  if t == 1 then textnumber14 = "560278708" end
  if t == 2 then textnumber14 = "558165172" end
  if t == 3 then textnumber14 = "560442549" end
  if t == 4 then textnumber14 = "558329013" end
  if t == 5 then textnumber14 = "560344246" end
  if t == 6 then textnumber14 = "557968566" end
  if t == 7 then textnumber14 = "559983799" end
  if t == 8 then textnumber14 = "557870263" end
  if t == 9 then textnumber14 = "560147632" end

  local textnumbers14 = ""

  if t == 1 then textnumbers14 = "1000" end
  if t == 2 then textnumbers14 = "2000" end
  if t == 3 then textnumbers14 = "3000" end
  if t == 4 then textnumbers14 = "4000" end
  if t == 5 then textnumbers14 = "5000" end
  if t == 6 then textnumbers14 = "6000" end
  if t == 7 then textnumbers14 = "7000" end
  if t == 8 then textnumbers14 = "8000" end
  if t == 9 then textnumbers14 = "9000" end

  local list = {}
  for i, v in ipairs(r) do
    table.insert(list, {
      address = v.address + 400,
      flags = gg.TYPE_DWORD,
      value = textnumber14,
      freeze = true
    })
 end

gg.addListItems(list)
gg.toast("Теперь у тебя уровень " .. textnumbers14 .. ", подними уровень,\n или поменяй мир чтоб значение обновилось")
end
end

function Number15()

  local t = gg.choice({
    "10000",
    "20000",
    "30000",
    "40000",
    "50000",
    "60000",
    "70000",
    "80000",
    "90000",
    "Назад"
  }, nil, "Выбери желаемое число")

  if t == nil then return end

  if t >=1 and t <=9 then

  local textnumber15 = ""

  if t == 1 then textnumber15 = "558034096" end
  if t == 2 then textnumber15 = "558591165" end
  if t == 3 then textnumber15 = "559148218" end
  if t == 4 then textnumber15 = "559443111" end
  if t == 5 then textnumber15 = "560000172" end
  if t == 6 then textnumber15 = "560557225" end
  if t == 7 then textnumber15 = "561114262" end
  if t == 8 then textnumber15 = "561933459" end
  if t == 9 then textnumber15 = "558296223" end

  local textnumbers15 = ""

  if t == 1 then textnumbers15 = "10000" end
  if t == 2 then textnumbers15 = "20000" end
  if t == 3 then textnumbers15 = "30000" end
  if t == 4 then textnumbers15 = "40000" end
  if t == 5 then textnumbers15 = "50000" end
  if t == 6 then textnumbers15 = "60000" end
  if t == 7 then textnumbers15 = "70000" end
  if t == 8 then textnumbers15 = "80000" end
  if t == 9 then textnumbers15 = "90000" end

  local list = {}
  for i, v in ipairs(r) do
    table.insert(list, {
      address = v.address + 400,
      flags = gg.TYPE_DWORD,
      value = textnumber15,
      freeze = true
    })
 end

gg.addListItems(list)
gg.toast("Теперь у тебя уровень " .. textnumbers15 .. ", подними уровень,\n или поменяй мир чтоб значение обновилось")
end
end

function Fly()

  local t = gg.choice({
    "Найти значение",
    "Поставить свои параметры",
    "Назад"
  }, nil, "Летающая яхта")
  if t == nil then return end
  if t == 1 then Search2() end
  if t == 2 then YouFly() end
end

function Search2()

gg.setRanges(gg.REGION_ANONYMOUS + gg.REGION_C_ALLOC)
gg.searchNumber("29000;500;15500;4400::13", gg.TYPE_FLOAT, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.processResume()
revert = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("999999;30000;-65;999999", gg.TYPE_FLOAT)
gg.processResume()

 r = gg.getResults(1)
 if #r == 0 then
  gg.toast("Не найдено")
  return
end

 local list = {}

 for i, v in ipairs(r) do

   table.insert(list, {
     address = v.address - 824,
     flags = gg.TYPE_FLOAT,
     value = 65,
   })

   table.insert(list, {
     address = v.address - 828,
     flags = gg.TYPE_FLOAT,
     value = 10000
   })
end

gg.setValues(list)
gg.toast("Готово, теперь можешь ставить свои параметры")
end

function YouFly()

  local t = gg.choice({
    "Высота",
    "Назад"
  }, nil, "Выбери что хочешь изменить")
  if t == nil then return end
  if t == 1 then you1() end
end

function you1()

  local t = gg.choice({
    "10 метров",
    "50 метров",
    "65 метров",
    "85 метров",
    "180 метров",
    "230 метров",
    "Ввести свою высоту",
    "Назад"
  }, nil, "Выбери высоту")
  if t == nil then return end
  if t == 1 then fly1() end
  if t == 2 then fly2() end
  if t == 3 then fly3() end
  if t == 4 then fly4() end
  if t == 5 then fly5() end
  if t == 6 then fly6() end
  if t == 7 then fly7() end
end

function fly1()

 local r = gg.getResults(1)
 if #r == 0 then
  gg.toast("Сначала найди значение")
  return
end


 local list = {}
 for i, v in ipairs(r) do
   table.insert(list, {
     address = v.address - 824,
     flags = gg.TYPE_FLOAT,
     value = 10
   })
end

gg.setValues(list)
gg.toast("Готово, яхта будет летать на высоте 10 метров")
end

function fly2()

 local r = gg.getResults(1)
 if #r == 0 then
  gg.toast("Сначала найди значение")
  return
end


 local list = {}
 for i, v in ipairs(r) do
   table.insert(list, {
     address = v.address - 824,
     flags = gg.TYPE_FLOAT,
     value = 50
   })
end

gg.setValues(list)
gg.toast("Готово, яхта будет летать на высоте 50 метров")
end

function fly3()

 local r = gg.getResults(1)
 if #r == 0 then
  gg.toast("Сначала найди значение")
  return
end


 local list = {}
 for i, v in ipairs(r) do
   table.insert(list, {
     address = v.address - 824,
     flags = gg.TYPE_FLOAT,
     value = 65
   })
end

gg.setValues(list)
gg.toast("Готово, яхта будет летать на высоте 65 метров")
end

function fly4()

 local r = gg.getResults(1)
 if #r == 0 then
  gg.toast("Сначала найди значение")
  return
end


 local list = {}
 for i, v in ipairs(r) do
   table.insert(list, {
     address = v.address - 824,
     flags = gg.TYPE_FLOAT,
     value = 85
   })
end

gg.setValues(list)
gg.toast("Готово, яхта будет летать на высоте 85 метров")
end

function fly5()

 local r = gg.getResults(1)
 if #r == 0 then
  gg.toast("Сначала найди значение")
  return
end


 local list = {}
 for i, v in ipairs(r) do
   table.insert(list, {
     address = v.address - 824,
     flags = gg.TYPE_FLOAT,
     value = 180
   })
end

gg.setValues(list)
gg.toast("Готово, яхта будет летать на высоте 180 метров")
end

function fly6()

 local r = gg.getResults(1)
 if #r == 0 then
  gg.toast("Сначала найди значение")
  return
end


 local list = {}
 for i, v in ipairs(r) do
   table.insert(list, {
     address = v.address - 824,
     flags = gg.TYPE_FLOAT,
     value = 230
   })
end

gg.setValues(list)
gg.toast("Готово, яхта будет летать на высоте 230 метров")
end

function fly7()

  local input = gg.prompt({
    "Введи своё растояние в метрах"
  }, nil, {"number"})
  if input == nil then return end

  local value = input[1]

 local r = gg.getResults(1)
 if #r == 0 then
  gg.toast("Сначала найди значение")
  return
end


 local list = {}
 for i, v in ipairs(r) do
   table.insert(list, {
     address = v.address - 824,
     flags = gg.TYPE_FLOAT,
     value = value
   })
end

gg.setValues(list)
gg.toast("Готово, яхта будет летать на высоте" .. value .. "метров")
end

function InfoScript()
  gg.alert("Мой скрипт\nВерсия 1.0\nФункции\n Нитро(без кд)\n бесплатные кард-паки\n много всего(денег, XP, и т.д.\n добавление нитро, починок\n изменение цвета интерфейса\n режим призрака, неподвижность(PlayerList хаки)\n изменение гравитации\n открытие секретных машин\n изменение ника\n изменение текстур прицепов на текстуры машин\n изменение груза(только на машинах Zed, Hercules)\n выход из машины в мультиплеере\n покупка всех машин(Открыть машины)\n Большой уровень\n Летающая яхта\n Используй скрипт только в добрых намериваниях для игроков!\n Автор:𓆩𓅃ᦋ⃟ꪹꪮ⃢ꪑ⃞ỉꪶ⃝ꪖ𓆪 \n сделано для Off The Road v.1.18.1 armeadi-v7a, Android TV 11")
end

while true do 
   if gg.isVisible(true) then
    gg.setVisible(false)
    menu()
  end
end
