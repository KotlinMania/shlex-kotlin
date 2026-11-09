import Testing
import Shlex

@Suite("Shlex exported split behavior")
struct ShlexExportTests {
    @Test("Splits whitespace-separated words")
    func splitsWords() {
        #expect(split(inStr: "foo baz") == ["foo", "baz"])
    }

    @Test("Concatenates quoted and unquoted fragments")
    func concatenatesQuotedFragments() {
        #expect(split(inStr: "foo\"bar\"baz") == ["foobarbaz"])
    }

    @Test("Rejects an unmatched quote")
    func rejectsUnmatchedQuote() {
        #expect(split(inStr: "foo\"bar") == nil)
    }
}
