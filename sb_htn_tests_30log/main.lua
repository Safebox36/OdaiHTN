local success, socket = pcall(require, "socket")

local startTime
if (success) then
    startTime = socket.gettime()
else
    startTime = os.clock()
end

print("> FluadHTN Tests")
dofile("sb_htn_tests_30log/ActionEffectTests.lua")
dofile("sb_htn_tests_30log/BaseContextTests.lua")
dofile("sb_htn_tests_30log/DomainBuilderTests.lua")
dofile("sb_htn_tests_30log/DomainTests.lua")
dofile("sb_htn_tests_30log/FuncConditionTests.lua")
dofile("sb_htn_tests_30log/FuncOperatorTests.lua")
dofile("sb_htn_tests_30log/PlannerTests.lua")
dofile("sb_htn_tests_30log/PrimitiveTaskTests.lua")
dofile("sb_htn_tests_30log/SelectorTests.lua")
dofile("sb_htn_tests_30log/SequenceTests.lua")
print("<")

print("---")
if (success) then
    print("Completed tests in " .. (socket.gettime() - startTime) .. " seconds.")
else
    print("Completed tests in " .. (os.clock() - startTime) .. " seconds.")
end