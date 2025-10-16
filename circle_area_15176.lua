-- Function to calculate the area of a circle
function circle_area(radius)
    if radius < 0 then
        error("Radius cannot be negative")
    end
    return math.pi * radius * radius
end

-- Example usage:
-- local area = circle_area(5)
-- print("Area of circle with radius 5: " .. area)