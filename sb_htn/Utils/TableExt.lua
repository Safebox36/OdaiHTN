if (table.size == nil) then
    ---@param t table
    function table.size(t)
        local count = 0
        for _ in pairs(t) do
            count = count + 1
        end
        return count
    end
end

---@param t table<string,number>
---@param value number
---@return string?
function table.getKey(t, value)
    for k, v in pairs(t) do
        if (v == value) then
            return k
        end
    end
end

if (jit) then
    pcall(require, "table.new")
    pcall(require, "table.clear")
end

if (table.new == nil) then
    ---@param n number
    ---@param m number
    function table.new(n, m)
        return {}
    end
end

if (table.clear == nil) then
    ---@param t table
    function table.clear(t)
        for k in pairs(t) do
            t[k] = nil
        end
    end
end