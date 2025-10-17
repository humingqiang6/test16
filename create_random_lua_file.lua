-- Script to create a random-named Lua file with student grades table and average calculation
math.randomseed(os.time()) -- Initialize random seed

-- Generate a random filename
local random_name = "grades_" .. math.random(10000, 99999) .. ".lua"

-- Lua code to be written to the random-named file
local lua_code = [[-- Lua table to store student grades
local student_grades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
function calculate_average(grades)
    local sum = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        sum = sum + student.grade
        count = count + 1
    end
    
    if count > 0 then
        return sum / count
    else
        return 0
    end
end

-- Calculate average
local avg = calculate_average(student_grades)
print("Student Grades:")
for i, student in ipairs(student_grades) do
    print(student.name .. ": " .. student.grade)
end

print("\nAverage Grade: " .. string.format("%.2f", avg))

-- Return the table and average for further use if needed
return {
    students = student_grades,
    average = avg
}
]]

-- Write the Lua code to the randomly named file
local file = io.open(random_name, "w")
if file then
    file:write(lua_code)
    file:close()
    print("Created file: " .. random_name)
else
    print("Error: Could not create file " .. random_name)
end