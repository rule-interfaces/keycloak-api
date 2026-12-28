public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KeycloakContracts2.Realms.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authz: Authz.Interface, Sendable {
        public protocol Interface {
            var resourceServer: KeycloakContracts2.Realms.Clients.Authz.ResourceServer { get }
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Authz: HTTP.Interface {}
