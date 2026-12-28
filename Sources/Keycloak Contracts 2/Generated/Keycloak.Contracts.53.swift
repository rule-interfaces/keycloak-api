public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KeycloakContracts2.Realms.Clients.Roles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Management: Management.Interface, Sendable {
        public protocol Interface {
            var permissions: KeycloakContracts2.Realms.Clients.Roles.Management.Permissions { get }
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Roles.Management: HTTP.Interface {}
