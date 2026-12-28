import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UPAttribute: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("displayName")
        public var displayName: String?
        public var validations: [String: JSON]?
        public var annotations: JSON?
        public var required: Keycloak.UPAttributeRequired?
        public var permissions: Keycloak.UPAttributePermissions?
        public var selector: Keycloak.UPAttributeSelector?
        public var group: String?
        public var multivalued: Bool?
        @Named("defaultValue")
        public var defaultValue: String?

        public init(
            name: String? = nil,
            displayName: String? = nil,
            validations: [String: JSON]? = nil,
            annotations: JSON? = nil,
            required: Keycloak.UPAttributeRequired? = nil,
            permissions: Keycloak.UPAttributePermissions? = nil,
            selector: Keycloak.UPAttributeSelector? = nil,
            group: String? = nil,
            multivalued: Bool? = nil,
            defaultValue: String? = nil
        ) {
            self.name = name
            self.displayName = displayName
            self.validations = validations
            self.annotations = annotations
            self.required = required
            self.permissions = permissions
            self.selector = selector
            self.group = group
            self.multivalued = multivalued
            self.defaultValue = defaultValue
        }
    }
}
