public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KeycloakContracts1.Realms.ClientTemplates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProtocolMappers: ProtocolMappers.Interface, Sendable {
        public protocol Interface {
            var addModels: KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.AddModels { get }
            var models: KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.Models { get }
            var protocolValue: KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.ProtocolValue { get }
        }
    }
}

extension KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers: HTTP.Interface {}
