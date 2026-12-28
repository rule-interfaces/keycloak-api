public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KeycloakContracts2.Realms.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProtocolMappers: ProtocolMappers.Interface, Sendable {
        public protocol Interface {
            var addModels: KeycloakContracts2.Realms.Clients.ProtocolMappers.AddModels { get }
            var models: KeycloakContracts2.Realms.Clients.ProtocolMappers.Models { get }
            var protocolValue: KeycloakContracts2.Realms.Clients.ProtocolMappers.ProtocolValue { get }
        }
    }
}

extension KeycloakContracts2.Realms.Clients.ProtocolMappers: HTTP.Interface {}
