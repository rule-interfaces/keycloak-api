#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Keycloak_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("KeycloakContracts1.Realms.AdminEvents.List.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.AdminEvents.List.route) }
            Self.record("KeycloakContracts1.Realms.AdminEvents.Delete.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.AdminEvents.Delete.route) }
            Self.record("KeycloakContracts1.Realms.AttackDetection.BruteForce.Users.DeleteRealm.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.AttackDetection.BruteForce.Users.DeleteRealm.route)
            }
            Self.record("KeycloakContracts1.Realms.AttackDetection.BruteForce.Users.Get.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.AttackDetection.BruteForce.Users.Get.route)
            }
            Self.record("KeycloakContracts1.Realms.AttackDetection.BruteForce.Users.DeleteRealmUserId.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.AttackDetection.BruteForce.Users.DeleteRealmUserId.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.AuthenticatorProviders.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.AuthenticatorProviders.List.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.ClientAuthenticatorProviders.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.ClientAuthenticatorProviders.List.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.Config.Create.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.Authentication.Config.Create.route) }
            Self.record("KeycloakContracts1.Realms.Authentication.Config.Get.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.Authentication.Config.Get.route) }
            Self.record("KeycloakContracts1.Realms.Authentication.Config.Replace.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.Authentication.Config.Replace.route) }
            Self.record("KeycloakContracts1.Realms.Authentication.Config.Delete.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.Authentication.Config.Delete.route) }
            Self.record("KeycloakContracts1.Realms.Authentication.ConfigDescription.Get.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.ConfigDescription.Get.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.Executions.Config.Create.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.Executions.Config.Create.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.Executions.Config.Get.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.Executions.Config.Get.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.Executions.Create.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.Authentication.Executions.Create.route) }
            Self.record("KeycloakContracts1.Realms.Authentication.Executions.Get.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.Authentication.Executions.Get.route) }
            Self.record("KeycloakContracts1.Realms.Authentication.Executions.Delete.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.Authentication.Executions.Delete.route) }
            Self.record("KeycloakContracts1.Realms.Authentication.Executions.LowerPriority.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.Executions.LowerPriority.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.Executions.RaisePriority.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.Executions.RaisePriority.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.Flows.Executions.Execution.Create.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.Flows.Executions.Execution.Create.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.Flows.Executions.Flow.Create.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.Flows.Executions.Flow.Create.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.Flows.Executions.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.Flows.Executions.List.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.Flows.Executions.Replace.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.Flows.Executions.Replace.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.Flows.List.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.Authentication.Flows.List.route) }
            Self.record("KeycloakContracts1.Realms.Authentication.Flows.Create.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.Authentication.Flows.Create.route) }
            Self.record("KeycloakContracts1.Realms.Authentication.Flows.Copy.route", expected: 4) { Benchmark.consume(KeycloakContracts1.Realms.Authentication.Flows.Copy.route) }
            Self.record("KeycloakContracts1.Realms.Authentication.Flows.Get.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.Authentication.Flows.Get.route) }
            Self.record("KeycloakContracts1.Realms.Authentication.Flows.Replace.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.Authentication.Flows.Replace.route) }
            Self.record("KeycloakContracts1.Realms.Authentication.Flows.Delete.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.Authentication.Flows.Delete.route) }
            Self.record("KeycloakContracts1.Realms.Authentication.FormActionProviders.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.FormActionProviders.List.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.FormProviders.List.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.Authentication.FormProviders.List.route) }
            Self.record("KeycloakContracts1.Realms.Authentication.PerClientConfigDescription.Get.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.PerClientConfigDescription.Get.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.RegisterRequiredAction.Create.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.RegisterRequiredAction.Create.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.RequiredActions.Config.Get.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.RequiredActions.Config.Get.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.RequiredActions.Config.Replace.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.RequiredActions.Config.Replace.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.RequiredActions.Config.Delete.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.RequiredActions.Config.Delete.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.RequiredActions.ConfigDescription.Get.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.RequiredActions.ConfigDescription.Get.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.RequiredActions.List.route", expected: 4) { Benchmark.consume(KeycloakContracts1.Realms.Authentication.RequiredActions.List.route) }
            Self.record("KeycloakContracts1.Realms.Authentication.RequiredActions.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts1.Realms.Authentication.RequiredActions.Get.route) }
            Self.record("KeycloakContracts1.Realms.Authentication.RequiredActions.Replace.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.RequiredActions.Replace.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.RequiredActions.Delete.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.RequiredActions.Delete.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.RequiredActions.LowerPriority.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.RequiredActions.LowerPriority.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.RequiredActions.RaisePriority.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.RequiredActions.RaisePriority.route)
            }
            Self.record("KeycloakContracts1.Realms.Authentication.UnregisteredRequiredActions.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.Authentication.UnregisteredRequiredActions.List.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientPolicies.Policies.Get.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.ClientPolicies.Policies.Get.route) }
            Self.record("KeycloakContracts1.Realms.ClientPolicies.Policies.Replace.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.ClientPolicies.Policies.Replace.route) }
            Self.record("KeycloakContracts1.Realms.ClientPolicies.Profiles.Get.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.ClientPolicies.Profiles.Get.route) }
            Self.record("KeycloakContracts1.Realms.ClientPolicies.Profiles.Replace.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.ClientPolicies.Profiles.Replace.route) }
            Self.record("KeycloakContracts1.Realms.ClientRegistrationPolicy.Providers.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientRegistrationPolicy.Providers.List.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientScopes.ProtocolMappers.AddModels.Create.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.ProtocolMappers.AddModels.Create.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("KeycloakContracts1.Realms.ClientScopes.ProtocolMappers.Models.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.ProtocolMappers.Models.List.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientScopes.ProtocolMappers.Models.Create.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.ProtocolMappers.Models.Create.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientScopes.ProtocolMappers.Models.Get.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.ProtocolMappers.Models.Get.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientScopes.ProtocolMappers.Models.Replace.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.ProtocolMappers.Models.Replace.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientScopes.ProtocolMappers.Models.Delete.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.ProtocolMappers.Models.Delete.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientScopes.ProtocolMappers.ProtocolValue.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.ProtocolMappers.ProtocolValue.List.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Clients.Available.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Clients.Available.List.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Clients.Composite.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Clients.Composite.List.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Clients.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Clients.List.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Clients.Create.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Clients.Create.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Clients.Delete.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Clients.Delete.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Realm.Available.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Realm.Available.List.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Realm.Composite.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Realm.Composite.List.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Realm.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Realm.List.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Realm.Create.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Realm.Create.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Realm.Delete.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Realm.Delete.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Get.route) }
            Self.record("KeycloakContracts1.Realms.ClientScopes.List.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.List.route) }
            Self.record("KeycloakContracts1.Realms.ClientScopes.Create.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.Create.route) }
            Self.record("KeycloakContracts1.Realms.ClientScopes.Get.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.Get.route) }
            Self.record("KeycloakContracts1.Realms.ClientScopes.Replace.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.Replace.route) }
            Self.record("KeycloakContracts1.Realms.ClientScopes.Delete.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.ClientScopes.Delete.route) }
            Self.record("KeycloakContracts1.Realms.ClientSessionStats.List.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.ClientSessionStats.List.route) }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.AddModels.Create.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.AddModels.Create.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.Models.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.Models.List.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.Models.Create.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.Models.Create.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.Models.Get.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.Models.Get.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.Models.Replace.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.Models.Replace.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.Models.Delete.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.Models.Delete.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.ProtocolValue.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.ProtocolValue.List.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients.Available.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients.Available.List.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients.Composite.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients.Composite.List.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients.List.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients.Create.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients.Create.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients.Delete.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients.Delete.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Realm.Available.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Realm.Available.List.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Realm.Composite.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Realm.Composite.List.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Realm.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Realm.List.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Realm.Create.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Realm.Create.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Realm.Delete.route", expected: 4) {
                Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Realm.Delete.route)
            }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Get.route) }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.List.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.List.route) }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.Create.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.Create.route) }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.Get.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.Get.route) }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.Replace.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.Replace.route) }
            Self.record("KeycloakContracts1.Realms.ClientTemplates.Delete.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.ClientTemplates.Delete.route) }
            Self.record("KeycloakContracts1.Realms.ClientTypes.Get.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.ClientTypes.Get.route) }
            Self.record("KeycloakContracts1.Realms.ClientTypes.Replace.route", expected: 3) { Benchmark.consume(KeycloakContracts1.Realms.ClientTypes.Replace.route) }
        }
    }
#endif
