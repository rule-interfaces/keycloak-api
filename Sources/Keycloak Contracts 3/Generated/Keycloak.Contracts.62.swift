public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KeycloakContracts3.Realms.RolesById {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Management: Management.Interface, Sendable {
        public protocol Interface {
            var permissions: KeycloakContracts3.Realms.RolesById.Management.Permissions { get }
        }
    }
}

extension KeycloakContracts3.Realms.RolesById.Management: HTTP.Interface {}
