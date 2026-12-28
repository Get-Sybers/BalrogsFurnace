package greeting

import "golang.org/x/text/language"

// Languages returns what a reader understands, from the header Accept-Language of a request.
func Languages(header string) []language.Tag {
	tags, _, err := language.ParseAcceptLanguage(header)
	if err != nil {
		return nil
	}
	return tags
}
