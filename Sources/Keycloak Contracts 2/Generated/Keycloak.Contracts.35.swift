public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KeycloakContracts2.Realms.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EvaluateScopes: EvaluateScopes.Interface, Sendable {
        public protocol Interface {
            var generateExampleAccessToken: KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleAccessToken { get }
            var generateExampleIdToken: KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleIdToken { get }
            var generateExampleSamlResponse: KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleSamlResponse { get }
            var generateExampleUserinfo: KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleUserinfo { get }
            var protocolMappers: KeycloakContracts2.Realms.Clients.EvaluateScopes.ProtocolMappers { get }
            var scopeMappings: KeycloakContracts2.Realms.Clients.EvaluateScopes.ScopeMappings { get }
        }
    }
}

extension KeycloakContracts2.Realms.Clients.EvaluateScopes: HTTP.Interface {}
