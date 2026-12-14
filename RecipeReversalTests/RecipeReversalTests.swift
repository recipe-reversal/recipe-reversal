import Foundation
import Testing
@testable import RecipeReversal

struct RecipeReversalTests {
    /// Smoke test: the test bundle is hosted inside the app it is meant to test.
    @Test func testsRunInsideTheApp() {
        #expect(Bundle.main.bundleIdentifier == "io.github.recipe-reversal.app")
    }
}
