local mc = require("sb_htn.Utils.middleclass")

---@class Queue
local Queue = mc.class("Queue")

function Queue:initialize()
    self.list = {}
    self.first = 1
    self.last = 0
end

---@param item any
function Queue:push(item)
    self.last = self.last + 1
    self.list[self.last] = item
end

---@return any?
function Queue:pop()
    if (self.first <= self.last) then
        local value = self.list[self.first]
        self.list[self.first] = nil
        self.first = self.first + 1
        return value
    end
end

---@return any?
function Queue:peek()
    return self.list[self.first]
end

function Queue:clear()
    table.clear(self.list)
    self.first = 1
    self.last = 0
end

---@param q Queue
function Queue:copy(q)
    table.clear(self.list)
    for k, v in pairs(q.list) do
        self.list[k] = v
    end
    self.first = q.first
    self.last = q.last
end

return Queue