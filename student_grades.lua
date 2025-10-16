-- Lua表存储学生成绩
local studentGrades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- 计算平均分
local total = 0
local count = 0
for name, grade in pairs(studentGrades) do
    total = total + grade
    count = count + 1
end

local average = total / count

-- 输出结果
print("学生成绩:")
for name, grade in pairs(studentGrades) do
    print(name .. ": " .. grade)
end

print("\n平均分: " .. string.format("%.2f", average))

-- 返回数据以便在其他地方使用
return {
    grades = studentGrades,
    average = average
}