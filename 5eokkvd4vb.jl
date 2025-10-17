"""
Function to solve quadratic equations of the form ax² + bx + c = 0
Returns the solutions as a tuple (x1, x2), where x1 and x2 can be real or complex numbers.
"""
function solve_quadratic(a, b, c)
    # Calculate discriminant
    discriminant = b^2 - 4*a*c
    
    # Calculate the two solutions
    sqrt_discriminant = sqrt(complex(discriminant))
    x1 = (-b + sqrt_discriminant) / (2*a)
    x2 = (-b - sqrt_discriminant) / (2*a)
    
    return x1, x2
end

# Example usage:
# a, b, c = 1, -5, 6  # For equation x² - 5x + 6 = 0
# solutions = solve_quadratic(a, b, c)
# println("Solutions: ", solutions)