local component = require("component")
local computer = require("computer")
local event = require("event")
local term = require("term")

function startShell()
    if not filesystem.exists("/shell.lua") then
        print("Ошибка: shell.lua не найден")
        return
    end
    
    local shell = loadfile("/shell.lua")
    if shell then
        shell()
    else
        print("Ошибка загрузки shell")
    end
end

function main()
    term.clear()
    print("=== Добро пожаловать в CustomOS ===")
    print("Версия 1.0")
    print("Память: " .. math.floor(computer.freeMemory()/1024) .. "K/" .. math.floor(computer.totalMemory()/1024) .. "K")
    
    -- Запускаем оболочку
    startShell()
end

main()