proc printMultiplicationTable() =
  for i in 1..10:
    for j in 1..10:
      let product = $ (i * j)
      # Простая реализация выравнивания по правому краю для 4-символьного поля
      var padding = ""
      for k in 0 ..< (4 - product.len):
        padding &= " "
      stdout.write(padding, product)
    echo ""

printMultiplicationTable()