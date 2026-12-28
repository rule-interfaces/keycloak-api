public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KeycloakContracts1.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClientPolicies: ClientPolicies.Interface, Sendable {
        public protocol Interface {
            var policies: KeycloakContracts1.Realms.ClientPolicies.Policies { get }
            var profiles: KeycloakContracts1.Realms.ClientPolicies.Profiles { get }
        }
    }
}

extension KeycloakContracts1.Realms.ClientPolicies: HTTP.Interface {}
