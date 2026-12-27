package greeting

import "testing"

func TestFor(t *testing.T) {
	for name, want := range map[string]string{"": "Hello, world", "you": "Hello, you", " you ": "Hello, you"} {
		if got := For(name); got != want {
			t.Errorf("For(%q) = %q, want %q", name, got, want)
		}
	}
}
