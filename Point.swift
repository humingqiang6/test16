import Foundation

/// A structure representing a point with x and y coordinates
struct Point {
    var x: Double
    var y: Double
    
    /// Initializes a point with the specified x and y coordinates
    init(x: Double = 0.0, y: Double = 0.0) {
        self.x = x
        self.y = y
    }
    
    /// Returns a string representation of the point
    var description: String {
        return "Point(x: \(x), y: \(y))"
    }
}

// Example usage:
let origin = Point()
let point = Point(x: 3.5, y: 7.2)

print(origin.description)
print(point.description)