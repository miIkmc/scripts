local url = "https://diego250x.neocities.org/scripthub/SlapBattlesFarm.txt"

local function startFarm()
    task.wait(5)

    for attempt = 1, 5 do
        local success, result = pcall(function()
            local source = game:HttpGet(url)
            assert(source and #source > 0, "Empty script")
            loadstring(source)()
        end)

        if success then
            return
        end

        warn("Farm launch failed:", result)
        task.wait(5)
    end
end

if queue_on_teleport then
    queue_on_teleport([[
        task.wait(5)
        loadstring(game:HttpGet("https://diego250x.neocities.org/scripthub/SlapBattlesFarm.txt"))()
    ]])
end

startFarm()
