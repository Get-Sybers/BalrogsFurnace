// Command hello greets the names it is given, or the world.
package main

import (
	"fmt"
	"os"
	"strings"

	"github.com/Get-Sybers/BalrogsFurnace/internal/greeting"
)

func main() {
	fmt.Println(greeting.For(strings.Join(os.Args[1:], " ")))
}
