import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientProfilesRepresentation: Hashable, Sendable, JSON.Coded {
        public var profiles: [Keycloak.ClientProfileRepresentation]?
        @Named("globalProfiles")
        public var globalProfiles: [Keycloak.ClientProfileRepresentation]?

        public init(profiles: [Keycloak.ClientProfileRepresentation]? = nil, globalProfiles: [Keycloak.ClientProfileRepresentation]? = nil) {
            self.profiles = profiles
            self.globalProfiles = globalProfiles
        }
    }
}
