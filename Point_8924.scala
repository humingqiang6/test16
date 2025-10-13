// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double)

// 将可执行代码包装在 object 中
object PointApp extends App {
  // 示例：创建一个 Point 实例
  val myPoint = Point(3.5, 7.2)
  println(s"创建的点是: $myPoint")
}