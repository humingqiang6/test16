// This is a Rust struct definition for a User.
// It would normally be placed in a .rs file within a Rust project.

#[derive(Debug, Clone)] // Derive common traits for printing and copying
struct User {
    name: String,
    age: u32, // Unsigned 32-bit integer for age
}

// Example of how to create an instance of the struct and print it
// This code block is illustrative and requires a main function to run.
/*
fn main() {
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    println!("Created user: {:?}", user);
}
*/

// A function to create a new user instance
impl User {
    fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
}