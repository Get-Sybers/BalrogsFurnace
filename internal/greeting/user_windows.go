package greeting

import "syscall"

// User returns the name that Windows has for whoever is logged in.
func User() string {
	name, _ := syscall.Getenv("USERNAME")
	return strings.TrimSpace(name)
}
