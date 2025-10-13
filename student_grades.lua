-- Lua script to store student grades and calculate average

-- Define a table to store student names and their grades
local studentGrades = {
    Alice = 85,
    Bob = 92,
    Charlie = 78,
    David = 96,
    Eve = 88
}

-- Function to calculate the average grade
local function calculateAverage(grades)
    local sum = 0
    local count = 0
    for name, grade in pairs(grades) do
        sum = sum + grade
        count = count + 1
    end
    if count == 0 then
        return 0 -- Avoid division by zero
    end
    return sum / count
end

-- Calculate and print the average
local average = calculateAverage(studentGrades)
print("Student Grades Table:")
for name, grade in pairs(studentGrades) do
    print(name .. ": " .. grade)
end
print("Average Grade: " .. average)

-- Return the table and average for potential further use if loaded as a module
return {
    grades = studentGrades,
    average = average
}