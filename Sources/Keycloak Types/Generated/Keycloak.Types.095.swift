import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserProfileAttributeGroupMetadata: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("displayHeader")
        public var displayHeader: String?
        @Named("displayDescription")
        public var displayDescription: String?
        public var annotations: JSON?

        public init(name: String? = nil, displayHeader: String? = nil, displayDescription: String? = nil, annotations: JSON? = nil) {
            self.name = name
            self.displayHeader = displayHeader
            self.displayDescription = displayDescription
            self.annotations = annotations
        }
    }
}
