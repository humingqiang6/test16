# 定义数据
categories <- c('A', 'B', 'C', 'D')
values <- c(10, 25, 15, 30)

# 创建柱状图
barplot(values, 
        names.arg = categories,
        main = 'Simple Bar Chart',
        xlab = 'Categories',
        ylab = 'Values',
        col = 'lightblue',
        border = 'black')

# 将图形保存为PDF文件
pdf('barchart_output.pdf')
barplot(values, 
        names.arg = categories,
        main = 'Simple Bar Chart',
        xlab = 'Categories',
        ylab = 'Values',
        col = 'lightblue',
        border = 'black')
dev.off() # 关闭图形设备