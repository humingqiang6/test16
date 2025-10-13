fn main() {
    // --- Ownership Rules Demonstration ---

    // 1. Each value in Rust has a variable that's called its owner.
    let s1 = String::from("hello");

    // 2. There can only be one owner at a time.
    // When s1 is moved to s2, s1 is no longer valid.
    let s2 = s1; // The value "hello" is moved from s1 to s2.
                 // s1 is now invalid and cannot be used.

    // println!("{}", s1); // This would cause a compile-time error!
    println!("s2 is now the owner: {}", s2);

    // 3. When the owner goes out of scope, the value will be dropped.
    // When `s2` goes out of scope here, the `String`'s memory is freed.

    // --- Borrowing Demonstration ---
    let s3 = String::from("world");

    // We pass a reference to `s3` to the function, not the value itself.
    // This is borrowing; `s3` keeps ownership.
    let len = calculate_length(&s3);

    println!("The string '{}' has {} characters.", s3, len);
    // `s3` is still valid here because it was only borrowed.

    // --- Mutable Borrowing ---
    let mut s4 = String::from("hi");
    println!("Before mutation: {}", s4);

    change_string(&mut s4);
    println!("After mutation: {}", s4);
}

// Function that borrows a reference to a String.
// It calculates the length without taking ownership.
fn calculate_length(s: &String) -> usize {
    s.len() // `s` is a reference, so it doesn't own the value.
            // When `s` goes out of scope, nothing happens to the original String.
}

// Function that takes a mutable reference to a String.
// It can modify the value because it has a mutable borrow.
fn change_string(s: &mut String) {
    s.push_str(", Rust!"); // This is allowed because `s` is a mutable reference.
}