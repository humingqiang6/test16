// Rust 所有权演示

fn main() {
    // 1. 变量绑定和所有权的获取
    let s1 = String::from("hello"); // s1 绑定到字符串，拥有其所有权
    println!("s1: {}", s1);

    // 2. 移动语义 (Move)
    let s2 = s1; // s1 的所有权被移动到 s2，s1 不再有效
    // println!("s1: {}", s1); // 这行代码会报错！因为 s1 不再拥有数据
    println!("s2: {}", s2);

    // 3. 克隆 (Clone) - 创建深拷贝
    let s3 = s2.clone(); // s3 获得 s2 数据的一个全新副本，s2 仍然有效
    println!("s2: {}, s3: {}", s2, s3);

    // 4. 函数与所有权
    let s4 = String::from("world");
    takes_ownership(s4); // s4 的所有权被移动到函数内部
    // println!("{}", s4); // 这行代码会报错！因为 s4 的所有权已被移动

    let x = 5; // i32 是 Copy 类型，不会发生移动
    makes_copy(x); // x 的值被复制（而非移动）到函数内部
    println!("x is still usable after makes_copy: {}", x); // x 仍然可用
}

// 该函数获取 String 的所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // 函数结束时，some_string 离开作用域，其值被丢弃 (dropped)
}

// 该函数接收一个 Copy 类型 (i32)
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // 函数结束时，some_integer 离开作用域，但因为是 Copy 类型，所以不发生任何特殊操作
}