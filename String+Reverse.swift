//
//  String+Reverse.swift
//  This file contains an extension for the String type to add a method that reverses the string.
//

extension String {
    /// Returns a new string with the characters in reversed order.
    ///
    /// Example:
    /// ```
    /// let original = "hello"
    /// let reversed = original.reversedString()
    /// print(reversed) // Prints "olleh"
    /// ```
    func reversedString() -> String {
        return String(self.reversed())
    }
}
