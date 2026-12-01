local mc = require("sb_htn.Utils.middleclass")
local IEffect = require("sb_htn.Effects.IEffect")
local EEffectType = require("sb_htn.Effects.EEffectType")

---@class ActionEffect<IContext> : IEffect
---@field private _action fun(IContext, EEffectType)
local ActionEffect = mc.class("ActionEffect", IEffect)

---@param name string
---@param effectType EEffectType
---@param action function<IContext>
---@param T IContext
function ActionEffect:initialize(T, name, effectType, action)
    self.Name = name
    self.Type = effectType
    self._action = action
    self.T = T
end

---@param ctx IContext
function ActionEffect:Apply(ctx)
    assert(ctx:isInstanceOf(self.T), "Unexpected context type!")
    if (ctx.LogDecomposition) then
        log("%i - ActionEffect.Apply:%s", ctx.CurrentDecompositionDepth, table.getKey(EEffectType, self.Type))
    end
    if (self._action) then self._action(ctx, self.Type) end
end

return ActionEffect