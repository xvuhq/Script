-- Bypass Adonis

local detected, kill

for _, v in getgc(true) do
    if typeof(v) == "table" then
        if typeof(rawget(v, "Detected")) == "function" and not detected then
            detected = rawget(v, "Detected")
            hookfunction(detected, function() return true end)
        end

        if rawget(v, "Variables") and rawget(v, "Process") and typeof(rawget(v, "Kill")) == "function" and not kill then
            kill = rawget(v, "Kill")
            hookfunction(kill, function() end)
        end
    end
end

local old
old = hookfunction(getrenv().debug.info, newcclosure(function(...)
    local func = ...
    if func == detected then
        return coroutine.yield(coroutine.running())
    end
    return old(...)
end))
