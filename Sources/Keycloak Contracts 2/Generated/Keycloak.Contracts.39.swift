public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KeycloakContracts2.Realms.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Management: Management.Interface, Sendable {
        public protocol Interface {
            var permissions: KeycloakContracts2.Realms.Clients.Management.Permissions { get }
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Management: HTTP.Interface {}
