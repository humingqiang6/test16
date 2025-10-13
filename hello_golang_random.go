package main

import (
	"fmt"
	"time"
)

func printNumbers(start, end int, done chan bool) {
	for i := start; i <= end; i++ {
		fmt.Println(i)
		time.Sleep(100 * time.Millisecond) // 延时使输出更清晰
	}
	done <- true // 通知任务完成
}

func main() {
	done := make(chan bool)
	go printNumbers(1, 10, done) // 启动协程
	<-done                       // 等待协程完成
}