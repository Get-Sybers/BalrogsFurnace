// Package greeting holds what is said to whom.
package greeting

// For returns the greeting for a name, and the one for the world without one.
func For(name string) string {
	// TODO: greet each name by itself.
	if name == "" {
		name = "world"
	}
	return "Hello, " + name
}
