fn main() {
    // Demonstrating ownership in Rust
    println!("--- Ownership Demo ---");

    // Variable `s1` owns the string data
    let s1 = String::from("hello");
    println!("Initial value of s1: {}", s1);

    // `s2` takes ownership of the data originally owned by `s1`
    // After this, `s1` is no longer valid (moved)
    let s2 = s1;
    println!("Value of s2 after move: {}", s2);

    // Uncommenting the line below would cause a compile-time error
    // because `s1` no longer owns the data.
    // println!("Value of s1 after move: {}", s1); // Error!

    // Demonstrating a function taking ownership
    let s3 = String::from("world");
    println!("Value of s3 before function call: {}", s3);
    take_ownership(s3); // `s3`'s value is moved into the function

    // Uncommenting the line below would cause a compile-time error
    // because `s3` no longer owns the data after the function call.
    // println!("Value of s3 after function call: {}", s3); // Error!

    // Demonstrating a function returning ownership
    let s4 = String::from("Rust");
    println!("Value of s4 before function call: {}", s4);
    let s5 = gives_ownership(s4); // `s4` is moved to the function, and its return value is moved to `s5`
    println!("Value of s5 after receiving ownership: {}", s5);

    // Demonstrating borrowing
    let s6 = String::from("borrowing");
    println!("Value of s6 before borrowing: {}", s6);
    borrow_string(&s6); // Pass a reference to `s6`, does not take ownership
    println!("Value of s6 after borrowing: {}", s6); // `s6` is still valid here
}

fn take_ownership(some_string: String) {
    println!("Value received in function (takes ownership): {}", some_string);
} // `some_string` goes out of scope here and is dropped

fn gives_ownership(some_string: String) -> String {
    println!("Value received in function (gives ownership): {}", some_string);
    some_string // Return ownership of the string
}

fn borrow_string(some_string: &String) {
    println!("Value received in function (borrowed): {}", some_string);
} // `some_string` is just a reference, so it doesn't own the data and doesn't drop it