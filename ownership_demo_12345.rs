// Rust Ownership Demonstration
// This code shows the three main rules of ownership in Rust

fn main() {
    // Rule 1: Each value in Rust has a variable that's called its owner
    let s1 = String::from("hello");
    println!("s1: {}", s1);

    // Rule 2: There can only be one owner at a time
    // When we transfer ownership, the original variable becomes invalid
    let s2 = s1; // Ownership of the value "hello" moves from s1 to s2
    // println!("s1: {}", s1); // This would cause a compile-time error!
    println!("s2: {}", s2);

    // Rule 3: When the owner goes out of scope, the value will be dropped
    // The memory is automatically freed when s2 goes out of scope

    // Demonstrating ownership with functions
    let s3 = String::from("world");
    take_ownership(s3); // Ownership of s3 is moved to the function
    // println!("s3: {}", s3); // This would cause a compile-time error!

    let x = 5;
    makes_copy(x); // x is copied (not moved) because it's an integer (Copy trait)
    println!("x is still accessible: {}", x); // This works fine!

    // Demonstrating borrowing
    let s4 = String::from("hello");
    let len = calculate_length(&s4); // Borrow s4 without taking ownership
    println!("The length of '{}' is {}.", s4, len); // s4 is still valid here

    // Mutable borrowing
    let mut s5 = String::from("hi");
    change(&mut s5); // Borrow s5 mutably
    println!("After change: {}", s5);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Taking ownership of: {}", some_string);
    // some_string goes out of scope here and the memory is freed
}

// Function that works with a copy (for types that implement Copy trait)
fn makes_copy(some_integer: i32) {
    println!("Got a copy of integer: {}", some_integer);
    // some_integer goes out of scope, but since it implements Copy, nothing special happens
}

// Function that borrows a reference to a String (doesn't take ownership)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference to a String, so it doesn't own the value
    // The String is not freed when this function returns
}

// Function that takes a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world"); // We can modify the string through the mutable reference
}

// Additional example to show borrowing rules
fn borrowing_example() {
    let mut s = String::from("hello");

    {
        let r1 = &mut s; // First mutable borrow
        // let r2 = &mut s; // This would cause a compile-time error!
        // Cannot have two mutable references to the same value at the same time
        println!("r1: {}", r1);
    } // r1 goes out of scope here, so we can create a new reference

    let r2 = &s; // Immutable borrow
    let r3 = &s; // Another immutable borrow
    // let r4 = &mut s; // This would cause a compile-time error!
    // Cannot have mutable and immutable references at the same time
    println!("r2: {}, r3: {}", r2, r3);
}