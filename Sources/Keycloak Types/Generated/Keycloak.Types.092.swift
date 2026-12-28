import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationDetailsJSONRepresentation: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var locations: [String]?
        public var actions: [String]?
        public var datatypes: [String]?
        public var identifier: String?
        public var privileges: [String]?
        @Named("customData")
        public var customData: JSON?

        public init(
            type: String? = nil,
            locations: [String]? = nil,
            actions: [String]? = nil,
            datatypes: [String]? = nil,
            identifier: String? = nil,
            privileges: [String]? = nil,
            customData: JSON? = nil
        ) {
            self.type = type
            self.locations = locations
            self.actions = actions
            self.datatypes = datatypes
            self.identifier = identifier
            self.privileges = privileges
            self.customData = customData
        }
    }
}
