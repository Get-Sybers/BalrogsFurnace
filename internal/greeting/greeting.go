// Package greeting holds what is said to whom.
package greeting

// For returns the greeting for a name.
// Without a name it returns the greeting for the world.
// The name is taken as it is.
// Nothing is trimmed from it.
func For(name string) string {
	if name == "" {
		name = "world"
	}
	return "Hello, " + name
}
