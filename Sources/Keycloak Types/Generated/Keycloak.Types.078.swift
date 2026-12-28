import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComponentExportRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        @Named("providerId")
        public var providerId: String?
        @Named("subType")
        public var subType: String?
        @Named("subComponents")
        public var subComponents: [String: [Keycloak.ComponentExportRepresentation]]?
        public var config: [String: [String]]?

        public init(
            id: String? = nil,
            name: String? = nil,
            providerId: String? = nil,
            subType: String? = nil,
            subComponents: [String: [Keycloak.ComponentExportRepresentation]]? = nil,
            config: [String: [String]]? = nil
        ) {
            self.id = id
            self.name = name
            self.providerId = providerId
            self.subType = subType
            self.subComponents = subComponents
            self.config = config
        }
    }
}
