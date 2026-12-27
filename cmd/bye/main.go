// Command bye says goodbye to the world.
package main

import (
	"fmt"
	"os"
)

func main() {
	if _, err := fmt.Println("Goodbye, world"); err != nil {
		os.Exit(1)
	}
}
