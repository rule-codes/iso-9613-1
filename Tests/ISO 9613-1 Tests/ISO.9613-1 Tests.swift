import ISO_9613_1
import Testing

@Suite
struct `ISO.9613-1 Tests` {
    @Test
    func `the old path names the same type as the part under its family`() {
        #expect(ISO.`9613-1`.self == ISO.`9613`.`1`.self)
    }
}
