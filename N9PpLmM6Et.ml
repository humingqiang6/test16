(* 封装数学函数的OCaml模块 *)
module MathFunctions = 
struct
  (* 基本算术运算 *)
  let add x y = x + y
  let subtract x y = x - y
  let multiply x y = x * y
  let divide x y = 
    if y = 0 then 
      failwith "Division by zero"
    else 
      x / y

  (* 浮点数运算 *)
  let addf x y = x +. y
  let subtractf x y = x -. y
  let multiplyf x y = x *. y
  let dividef x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y

  (* 幂运算 *)
  let power x y = x ** y

  (* 平方根 *)
  let sqrt x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      sqrt x

  (* 绝对值 *)
  let abs_int x = if x >= 0 then x else -x
  let abs_float x = if x >= 0.0 then x else -. x

  (* 最大值和最小值 *)
  let max_int x y = if x > y then x else y
  let min_int x y = if x < y then x else y
  let max_float x y = if x > y then x else y
  let min_float x y = if x < y then x else y

  (* 三角函数 *)
  let sin x = sin x
  let cos x = cos x
  let tan x = tan x

  (* 对数函数 *)
  let log x = 
    if x <= 0.0 then 
      failwith "Logarithm of non-positive number"
    else 
      log x
  let log10 x = 
    if x <= 0.0 then 
      failwith "Log10 of non-positive number"
    else 
      log10 x

  (* 圆周率 *)
  let pi = 3.14159265358979323846

  (* 指数函数 *)
  let exp x = exp x
  
  (* 阶乘 *)
  let factorial n = 
    if n < 0 then 
      failwith "Factorial of negative number"
    else
      let rec fact acc i = 
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n
end