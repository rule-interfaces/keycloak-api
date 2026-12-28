public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KeycloakContracts2.Realms.Clients.EvaluateScopes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ScopeMappings: ScopeMappings.Interface, Sendable {
        public protocol Interface {
            var granted: KeycloakContracts2.Realms.Clients.EvaluateScopes.ScopeMappings.Granted { get }
            var notGranted: KeycloakContracts2.Realms.Clients.EvaluateScopes.ScopeMappings.NotGranted { get }
        }
    }
}

extension KeycloakContracts2.Realms.Clients.EvaluateScopes.ScopeMappings: HTTP.Interface {}
