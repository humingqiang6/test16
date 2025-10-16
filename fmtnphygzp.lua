-- 学生成绩数据
local studentGrades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88,
}

-- 平均分
local average = 87.80

-- 输出结果
print("学生成绩:")
for name, grade in pairs(studentGrades) do
    print(name .. ": " .. grade)
end

print("\n平均分: " .. average)

-- 返回数据
return {
    grades = studentGrades,
    average = average
}
