local function setResources(command)
    for _, name in ipairs(Config.ReplaceResources) do
        local state = GetResourceState(name)
        local running = state == 'started' or state == 'starting'
        if (command == 'stop' and running) or (command == 'ensure' and state ~= 'missing') then
            ExecuteCommand(('%s %s'):format(command, name))
        end
    end
end

AddEventHandler('onResourceStart', function(resource)
    if resource == GetCurrentResourceName() then
        CreateThread(function()
            Wait(1000)
            setResources('stop')
            Wait(2000)
            for _, name in ipairs(Config.ReplaceResources) do
                if GetResourceState(name) == 'started' then
                    print(('^3[aendir-hud] %s could not be stopped. Add to server.cfg: add_ace resource.aendir-hud command.stop allow^0'):format(name))
                end
            end
        end)
        return
    end
    for _, name in ipairs(Config.ReplaceResources) do
        if resource == name and GetResourceState(GetCurrentResourceName()) == 'started' then
            ExecuteCommand(('stop %s'):format(name))
        end
    end
end)

AddEventHandler('onResourceStop', function(resource)
    if resource ~= GetCurrentResourceName() then return end
    setResources('ensure')
end)
