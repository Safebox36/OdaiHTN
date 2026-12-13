local success, socket = pcall(require, "socket")

local startTime
if (success) then
    startTime = socket.gettime()
else
    startTime = os.clock()
end

print("> FluadHTN Tests")
dofile("sb_htn_tests/ActionEffectTests.lua")
dofile("sb_htn_tests/BaseContextTests.lua")
dofile("sb_htn_tests/DomainBuilderTests.lua")
dofile("sb_htn_tests/DomainTests.lua")
dofile("sb_htn_tests/FuncConditionTests.lua")
dofile("sb_htn_tests/FuncOperatorTests.lua")
dofile("sb_htn_tests/PlannerTests.lua")
dofile("sb_htn_tests/PrimitiveTaskTests.lua")
dofile("sb_htn_tests/SelectorTests.lua")
dofile("sb_htn_tests/SequenceTests.lua")
print("<")

print("---")
if (success) then
    print("Completed tests in " .. (socket.gettime() - startTime) .. " seconds.")
else
    print("Completed tests in " .. (os.clock() - startTime) .. " seconds.")
end