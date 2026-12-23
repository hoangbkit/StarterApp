import Testing
@testable import Shared

@Suite("Greeter tests")
struct GreeterTests {
    let greeter = Greeter()

    @Test func greetsName() {
        #expect(greeter.greet(name: "StarterApp") == "Hello, StarterApp!")
    }

    @Test func greetsEmptyStringWithWorld() {
        #expect(greeter.greet(name: "   ") == "Hello, World!")
    }
}

@Suite("MathHelpers tests")
struct MathHelpersTests {
    @Test func addsNumbers() {
        #expect(MathHelpers.add(2, 3) == 5)
    }

    @Test func clampsValueWithinBounds() {
        #expect(MathHelpers.clamp(5, min: 0, max: 10) == 5)
        #expect(MathHelpers.clamp(-3, min: 0, max: 10) == 0)
        #expect(MathHelpers.clamp(42, min: 0, max: 10) == 10)
    }
}
