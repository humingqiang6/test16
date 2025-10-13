package main

import (
	"fmt"
	"time"
)

func printNumbers() {
	for i := 1; i <= 10; i++ {
		fmt.Println(i)
	}
}

func main() {
	go printNumbers()
	// 等待协程完成
	time.Sleep(time.Second * 1)
}