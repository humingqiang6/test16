-- 生成随机命名的Lua文件并写入学生成绩数据
math.randomseed(os.time()) -- 设置随机种子

-- 生成随机文件名
local randomName = ""
for i = 1, 10 do
    randomName = randomName .. string.char(math.random(97, 122)) -- 生成随机小写字母
end

local fileName = "/workspace/" .. randomName .. ".lua"

-- 学生成绩数据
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

-- 将数据写入随机命名的文件
local file = io.open(fileName, "w")
if file then
    file:write("-- 学生成绩数据\n")
    file:write("local studentGrades = {\n")
    for name, grade in pairs(studentGrades) do
        file:write(string.format("    [\"%s\"] = %d,\n", name, grade))
    end
    file:write("}\n\n")
    
    file:write("-- 平均分\n")
    file:write(string.format("local average = %.2f\n\n", average))
    
    file:write("-- 输出结果\n")
    file:write("print(\"学生成绩:\")\n")
    file:write("for name, grade in pairs(studentGrades) do\n")
    file:write("    print(name .. \": \" .. grade)\n")
    file:write("end\n\n")
    
    file:write("print(\"\\n平均分: \" .. average)\n\n")
    
    file:write("-- 返回数据\n")
    file:write("return {\n")
    file:write("    grades = studentGrades,\n")
    file:write("    average = average\n")
    file:write("}\n")
    
    file:close()
    print("文件已保存为: " .. fileName)
else
    print("无法创建文件: " .. fileName)
end