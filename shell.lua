local component = require("component")
local computer = require("computer")
local event = require("event")
local filesystem = require("filesystem")
local term = require("term")

function executeCommand(cmd)
    local parts = {}
    for part in cmd:gmatch("%S+") do
        table.insert(parts, part)
    end
    
    if #parts == 0 then return end
    
    local command = parts[1]
    local args = {}
    for i = 2, #parts do
        table.insert(args, parts[i])
    end
    
    if command == "help" then
        print("Доступные команды:")
        print("help - это сообщение")
        print("ls [path] - список файлов")
        print("cat <file> - показать файл")
        print("reboot - перезагрузка")
        print("bios - настройка BIOS")
        print("free - информация о памяти")
    elseif command == "ls" then
        local path = args[1] or "/"
        if filesystem.exists(path) then
            if filesystem.isDirectory(path) then
                for file in filesystem.list(path) do
                    print(file)
                end
            else
                print(path .. " (файл)")
            end
        else
            print("Путь не существует: " .. path)
        end
    elseif command == "cat" then
        if #args < 1 then
            print("Использование: cat <file>")
            return
        end
        local file = io.open(args[1], "r")
        if file then
            print(file:read("*a"))
            file:close()
        else
            print("Файл не найден: " .. args[1])
        end
    elseif command == "reboot" then
        computer.shutdown(true)
    elseif command == "bios" then
        local bios = loadfile("/main.lua")
        if bios then
            bios()
        end
    elseif command == "free" then
        print("Свободно: " .. math.floor(computer.freeMemory()/1024) .. "K")
        print("Всего: " .. math.floor(computer.totalMemory()/1024) .. "K")
    else
        print("Команда не найдена: " .. command)
        print("Введите 'help' для списка команд")
    end
end

function main()
    while true do
        io.write("OS> ")
        local cmd = io.read()
        if cmd == "exit" then
            break
        end
        executeCommand(cmd)
    end
end

main()