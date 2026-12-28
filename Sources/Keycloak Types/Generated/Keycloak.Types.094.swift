import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserProfileAttributeMetadata: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("displayName")
        public var displayName: String?
        public var required: Bool?
        @Named("readOnly")
        public var readOnly: Bool?
        public var annotations: JSON?
        public var validators: [String: JSON]?
        public var group: String?
        public var multivalued: Bool?
        @Named("defaultValue")
        public var defaultValue: String?

        public init(
            name: String? = nil,
            displayName: String? = nil,
            required: Bool? = nil,
            readOnly: Bool? = nil,
            annotations: JSON? = nil,
            validators: [String: JSON]? = nil,
            group: String? = nil,
            multivalued: Bool? = nil,
            defaultValue: String? = nil
        ) {
            self.name = name
            self.displayName = displayName
            self.required = required
            self.readOnly = readOnly
            self.annotations = annotations
            self.validators = validators
            self.group = group
            self.multivalued = multivalued
            self.defaultValue = defaultValue
        }
    }
}
