public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserProfileMetadata: Hashable, Sendable, JSON.Coded {
        public var attributes: [Keycloak.UserProfileAttributeMetadata]?
        public var groups: [Keycloak.UserProfileAttributeGroupMetadata]?

        public init(attributes: [Keycloak.UserProfileAttributeMetadata]? = nil, groups: [Keycloak.UserProfileAttributeGroupMetadata]? = nil) {
            self.attributes = attributes
            self.groups = groups
        }
    }
}
