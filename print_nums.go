package main

import (
	"fmt"
)

func printNums(start, end int) {
	for i := start; i <= end; i++ {
		fmt.Println(i)
	}
}

func main() {
	// Create a channel to synchronize the goroutine
	done := make(chan bool)

	// Start the goroutine to print numbers 1 to 10
	go func() {
		printNums(1, 10)
		done <- true // Send a signal when the goroutine finishes
	}()

	<-done // Wait to receive the signal from the goroutine
}