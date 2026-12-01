local mc = require("sb_htn.Utils.middleclass")
local IFactory = require("sb_htn.Factory.IFactory")
local Queue = require("sb_htn.Utils.Queue")

---@class DefaultFactory : IFactory
local DefaultFactory = mc.class("DefaultFactory", IFactory)

---@param T type
---@param length integer
---@return any[]
function DefaultFactory:CreateArray(T, length)
    return table.new(length, length)
end

---@param T type
---@return any[]
function DefaultFactory:CreateList(T)
    return {}
end

---@param T type
---@return Queue
function DefaultFactory:CreateQueue(T)
    return Queue:new()
end

---@param T type
---@param array any[]
---@return boolean
function DefaultFactory:FreeArray(T, array)
    table.clear(array)
    return table.size(array) == 0
end

---@param T type
---@param list any[]
---@return boolean
function DefaultFactory:FreeList(T, list)
    table.clear(list)
    return table.size(list) == 0
end

---@param T type
---@param queue Queue
---@return boolean
function DefaultFactory:FreeQueue(T, queue)
    queue:clear()
    return queue:isInstanceOf(Queue)
end

---@param T type
---@param obj any
---@return boolean
function DefaultFactory:Free(T, obj)
    obj = nil
    return obj == nil
end

return DefaultFactory