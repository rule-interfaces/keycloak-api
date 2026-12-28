public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KeycloakContracts1.Realms.ClientScopes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProtocolMappers: ProtocolMappers.Interface, Sendable {
        public protocol Interface {
            var addModels: KeycloakContracts1.Realms.ClientScopes.ProtocolMappers.AddModels { get }
            var models: KeycloakContracts1.Realms.ClientScopes.ProtocolMappers.Models { get }
            var protocolValue: KeycloakContracts1.Realms.ClientScopes.ProtocolMappers.ProtocolValue { get }
        }
    }
}

extension KeycloakContracts1.Realms.ClientScopes.ProtocolMappers: HTTP.Interface {}
