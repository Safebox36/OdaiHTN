local class = require("sb_htn.Utils.30log")

---@class Stack
local Stack = class("Stack")

function Stack:init()
    self.list = {}
end

---@param item any
function Stack:push(item)
    self.list[table.size(self.list) + 1] = item
end

---@return any
function Stack:pop()
    if table.size(self.list) > 0 then
        return table.remove(self.list, table.size(self.list))
    end
end

---@return any
function Stack:peek()
    return self.list[table.size(self.list)]
end

function Stack:clear()
    table.clear(self.list)
end

---@param s Stack
function Stack:copy(s)
    self:clear()
    for k, v in pairs(s.list) do
        self.list[k] = v
    end
end

return Stack