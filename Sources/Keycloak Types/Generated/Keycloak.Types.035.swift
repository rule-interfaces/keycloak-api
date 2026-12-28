import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamlExampleResponse: Hashable, Sendable, JSON.Coded {
        @Named("samlResponse")
        public var samlResponse: String?

        public init(samlResponse: String? = nil) {
            self.samlResponse = samlResponse
        }
    }
}
