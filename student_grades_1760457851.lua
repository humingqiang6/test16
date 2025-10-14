-- Lua script to store student grades and calculate average

-- Define a table to store student names and their grades
local student_grades = {
    Alice = 85,
    Bob = 92,
    Charlie = 78,
    David = 96,
    Eve = 88
}

-- Function to calculate the average grade
local function calculate_average(grades)
    local sum = 0
    local count = 0
    for name, grade in pairs(grades) do
        sum = sum + grade
        count = count + 1
    end
    if count == 0 then
        return 0
    else
        return sum / count
    end
end

-- Calculate the average
local average_grade = calculate_average(student_grades)

-- Print the table and the average
print("Student Grades:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

print("\nAverage Grade: " .. average_grade)

-- Return the table and average for potential use elsewhere
return {
    grades = student_grades,
    average = average_grade
}