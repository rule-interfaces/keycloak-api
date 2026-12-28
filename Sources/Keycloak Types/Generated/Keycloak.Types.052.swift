import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationIdentityProviderLinkRepresentation: Hashable, Sendable, JSON.Coded {
        @Named("organizationId")
        public var organizationId: String?
        @Named("autoMembership")
        public var autoMembership: Bool?
        @Named("membershipType")
        public var membershipType: String?

        public init(organizationId: String? = nil, autoMembership: Bool? = nil, membershipType: String? = nil) {
            self.organizationId = organizationId
            self.autoMembership = autoMembership
            self.membershipType = membershipType
        }
    }
}
