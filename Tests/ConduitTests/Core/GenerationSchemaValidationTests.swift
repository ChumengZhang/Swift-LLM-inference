import Testing
@testable import Conduit

@Suite("GenerationSchema Validation")
struct GenerationSchemaValidationTests {
    @Test("Dynamic anyOf with empty choices throws instead of producing invalid schema")
    func dynamicAnyOfWithEmptyChoicesThrows() {
        let root = DynamicGenerationSchema(
            name: "EmptyUnion",
            description: "invalid union",
            anyOf: [DynamicGenerationSchema]()
        )

        #expect(throws: GenerationSchema.SchemaError.self) {
            _ = try GenerationSchema(root: root, dependencies: [])
        }
    }
}
