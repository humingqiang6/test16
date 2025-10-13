// StringExtension_20231012.swift

extension String {
    /// Reverses the string in place.
    mutating func reverse() {
        self = String(self.reversed())
    }

    /// Returns a new string with the characters in reverse order.
    /// - Returns: A new string with characters reversed.
    func reversed() -> String {
        return String(self.reversed())
    }
}

// Example usage:
// var str = "hello"
// str.reverse()
// print(str) // Output: "olleh"
//
// let originalStr = "world"
// let reversedStr = originalStr.reversed()
// print(reversedStr) // Output: "dlrow"