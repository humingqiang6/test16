case class Point(x: Double, y: Double)

object Point {
  def main(args: Array[String]): Unit = {
    val point = Point(1.0, 2.5)
    val fileName = "Point_" + System.currentTimeMillis() + ".txt"
    import java.io._
    val writer = new PrintWriter(new File(fileName))
    writer.write(point.toString)
    writer.close()
    println(s"Point saved to $fileName")
  }
}