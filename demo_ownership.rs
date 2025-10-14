fn main() {
    // --- Ownership Rules Demonstration ---

    // 1. Each value in Rust has a variable that's called its owner.
    // 2. There can only be one owner at a time.
    // 3. When the owner goes out of scope, the value will be dropped.

    // Example 1: Basic ownership and move semantics
    println!("--- Example 1: Basic Ownership and Move ---");
    {
        let s1 = String::from("hello"); // s1 owns the String "hello"
        println!("s1: {}", s1);

        let s2 = s1; // The value "hello" is MOVED from s1 to s2. s1 is now invalid.
        // println!("s1: {}", s1); // This line would cause a compile-time error!

        println!("s2: {}", s2);
        // s1 goes out of scope here, but nothing happens because it was moved.
        // s2 goes out of scope here and "hello" is dropped.
    }

    // Example 2: Ownership and functions
    println!("\n--- Example 2: Ownership and Functions ---");
    {
        let s = String::from("hello"); // s comes into scope
        takes_ownership(s);           // s's value moves into the function...
        // println!("{}", s);        // ... so it's no longer valid here

        let x = 5; // x comes into scope
        makes_copy(x); // x would move into the function, but i32 implements Copy, so it's copied instead.
        println!("x is still valid after the function call: {}", x); // So x is still valid here
    }

    // Example 3: Returning values and scope
    println!("\n--- Example 3: Returning Values ---");
    {
        let s1 = String::from("hello");
        let (s2, len) = calculate_length(s1); // s1 is moved into the function, and s2 is returned, taking ownership back
        println!("The length of '{}' is {}.", s2, len);
    }
}

// This function takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("The function took ownership and will print: {}", some_string);
    // `some_string` goes out of scope and `drop` is called. The memory is freed.
}

// This function takes a copy of a value (i32 implements the `Copy` trait)
fn makes_copy(some_integer: i32) {
    println!("The function took a copy and will print: {}", some_integer);
    // `some_integer` goes out of scope. Nothing special happens.
}

// This function takes ownership of a String and returns ownership of the same String along with its length
fn calculate_length(s: String) -> (String, usize) {
    let length = s.len(); // len() returns the length of a String
    (s, length) // Return ownership of `s` and the calculated length
}