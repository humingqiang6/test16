import random
import string
import os

# 生成随机文件名
random_name = ''.join(random.choices(string.ascii_lowercase, k=10))
file_name = f"/workspace/{random_name}.lua"

# 学生成绩数据
student_grades = {
    "Alice": 85,
    "Bob": 92,
    "Charlie": 78,
    "Diana": 96,
    "Eve": 88
}

# 计算平均分
total = sum(student_grades.values())
count = len(student_grades)
average = total / count

# 将数据写入随机命名的文件
with open(file_name, 'w', encoding='utf-8') as file:
    file.write("-- 学生成绩数据\n")
    file.write("local studentGrades = {\n")
    for name, grade in student_grades.items():
        file.write(f'    ["{name}"] = {grade},\n')
    file.write("}\n\n")
    
    file.write(f"-- 平均分\n")
    file.write(f"local average = {average:.2f}\n\n")
    
    file.write("-- 输出结果\n")
    file.write('print("学生成绩:")\n')
    file.write("for name, grade in pairs(studentGrades) do\n")
    file.write('    print(name .. ": " .. grade)\n')
    file.write("end\n\n")
    
    file.write('print("\\n平均分: " .. average)\n\n')
    
    file.write("-- 返回数据\n")
    file.write("return {\n")
    file.write("    grades = studentGrades,\n")
    file.write("    average = average\n")
    file.write("}\n")

print(f"文件已保存为: {file_name}")