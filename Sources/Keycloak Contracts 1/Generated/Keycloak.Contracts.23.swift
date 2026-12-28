public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KeycloakContracts1.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authentication: Authentication.Interface, Sendable {
        public protocol Interface {
            var authenticatorProviders: KeycloakContracts1.Realms.Authentication.AuthenticatorProviders { get }
            var clientAuthenticatorProviders: KeycloakContracts1.Realms.Authentication.ClientAuthenticatorProviders { get }
            var config: KeycloakContracts1.Realms.Authentication.Config { get }
            var configDescription: KeycloakContracts1.Realms.Authentication.ConfigDescription { get }
            var executions: KeycloakContracts1.Realms.Authentication.Executions { get }
            var flows: KeycloakContracts1.Realms.Authentication.Flows { get }
            var formActionProviders: KeycloakContracts1.Realms.Authentication.FormActionProviders { get }
            var formProviders: KeycloakContracts1.Realms.Authentication.FormProviders { get }
            var perClientConfigDescription: KeycloakContracts1.Realms.Authentication.PerClientConfigDescription { get }
            var registerRequiredAction: KeycloakContracts1.Realms.Authentication.RegisterRequiredAction { get }
            var requiredActions: KeycloakContracts1.Realms.Authentication.RequiredActions { get }
            var unregisteredRequiredActions: KeycloakContracts1.Realms.Authentication.UnregisteredRequiredActions { get }
        }
    }
}

extension KeycloakContracts1.Realms.Authentication: HTTP.Interface {}
