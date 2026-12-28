package greeting

import "testing"

func TestLanguages(t *testing.T) {
	if got := Languages("de, en;q=0.8"); len(got) != 2 || got[0].String() != "de" {
		t.Errorf("Languages() = %v", got)
	}
}
