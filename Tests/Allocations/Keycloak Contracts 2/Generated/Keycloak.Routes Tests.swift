#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Keycloak_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Import.Create.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Import.Create.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Evaluate.Create.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Evaluate.Create.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Providers.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Providers.List.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Search.Get.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Search.Get.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.List.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Create.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Create.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Policy.Evaluate.Create.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Policy.Evaluate.Create.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Policy.Providers.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Policy.Providers.List.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Policy.Search.Get.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Policy.Search.Get.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Policy.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Policy.List.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Policy.Create.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Policy.Create.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Search.Get.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Search.Get.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Attributes.Get.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Attributes.Get.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Permissions.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Permissions.List.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Scopes.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Scopes.List.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.List.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Create.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Create.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Get.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Get.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Replace.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Replace.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Delete.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Delete.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Search.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Search.List.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Permissions.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Permissions.List.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Resources.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Resources.List.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.List.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Create.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Create.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Get.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Get.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Replace.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Replace.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Delete.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Delete.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Settings.Get.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Settings.Get.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Get.route) }
            Self.record("KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Replace.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Replace.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.AvailableClientScopes.List.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.AvailableClientScopes.List.route) }
            Self.record("KeycloakContracts2.Realms.Clients.Certificates.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Certificates.Get.route) }
            Self.record("KeycloakContracts2.Realms.Clients.Certificates.Download.route", expected: 5) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Certificates.Download.route) }
            Self.record("KeycloakContracts2.Realms.Clients.Certificates.Generate.route", expected: 5) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Certificates.Generate.route) }
            Self.record("KeycloakContracts2.Realms.Clients.Certificates.GenerateAndDownload.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Certificates.GenerateAndDownload.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Certificates.Upload.route", expected: 5) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Certificates.Upload.route) }
            Self.record("KeycloakContracts2.Realms.Clients.Certificates.UploadCertificate.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Certificates.UploadCertificate.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.ClientSecret.Rotated.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.ClientSecret.Rotated.Get.route) }
            Self.record("KeycloakContracts2.Realms.Clients.ClientSecret.Rotated.Delete.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.ClientSecret.Rotated.Delete.route) }
            Self.record("KeycloakContracts2.Realms.Clients.ClientSecret.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.ClientSecret.Get.route) }
            Self.record("KeycloakContracts2.Realms.Clients.ClientSecret.Create.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.ClientSecret.Create.route) }
            Self.record("KeycloakContracts2.Realms.Clients.DefaultClientScopes.List.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.DefaultClientScopes.List.route) }
            Self.record("KeycloakContracts2.Realms.Clients.DefaultClientScopes.Add.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.DefaultClientScopes.Add.route) }
            Self.record("KeycloakContracts2.Realms.Clients.DefaultClientScopes.Delete.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.DefaultClientScopes.Delete.route) }
            Self.record("KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleAccessToken.Get.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleAccessToken.Get.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleIdToken.Get.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleIdToken.Get.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleSamlResponse.Get.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleSamlResponse.Get.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleUserinfo.Get.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleUserinfo.Get.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.EvaluateScopes.ProtocolMappers.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.EvaluateScopes.ProtocolMappers.List.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("KeycloakContracts2.Realms.Clients.EvaluateScopes.ScopeMappings.Granted.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.EvaluateScopes.ScopeMappings.Granted.List.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.EvaluateScopes.ScopeMappings.NotGranted.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.EvaluateScopes.ScopeMappings.NotGranted.List.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Installation.Providers.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Installation.Providers.Get.route) }
            Self.record("KeycloakContracts2.Realms.Clients.Management.Permissions.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Management.Permissions.Get.route) }
            Self.record("KeycloakContracts2.Realms.Clients.Management.Permissions.Replace.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Management.Permissions.Replace.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Nodes.Create.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Nodes.Create.route) }
            Self.record("KeycloakContracts2.Realms.Clients.Nodes.Delete.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Nodes.Delete.route) }
            Self.record("KeycloakContracts2.Realms.Clients.OfflineSessionCount.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.OfflineSessionCount.Get.route) }
            Self.record("KeycloakContracts2.Realms.Clients.OfflineSessions.List.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.OfflineSessions.List.route) }
            Self.record("KeycloakContracts2.Realms.Clients.OptionalClientScopes.List.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.OptionalClientScopes.List.route) }
            Self.record("KeycloakContracts2.Realms.Clients.OptionalClientScopes.Add.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.OptionalClientScopes.Add.route) }
            Self.record("KeycloakContracts2.Realms.Clients.OptionalClientScopes.Delete.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.OptionalClientScopes.Delete.route) }
            Self.record("KeycloakContracts2.Realms.Clients.ProtocolMappers.AddModels.Create.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.ProtocolMappers.AddModels.Create.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.List.route", expected: 5) { Benchmark.consume(KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.List.route) }
            Self.record("KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.Create.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.Create.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.Get.route", expected: 5) { Benchmark.consume(KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.Get.route) }
            Self.record("KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.Replace.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.Replace.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.Delete.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.Delete.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.ProtocolMappers.ProtocolValue.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.ProtocolMappers.ProtocolValue.List.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Roles.Composites.Clients.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Roles.Composites.Clients.List.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Roles.Composites.Realm.List.route", expected: 5) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Roles.Composites.Realm.List.route) }
            Self.record("KeycloakContracts2.Realms.Clients.Roles.Composites.List.route", expected: 5) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Roles.Composites.List.route) }
            Self.record("KeycloakContracts2.Realms.Clients.Roles.Composites.Create.route", expected: 5) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Roles.Composites.Create.route) }
            Self.record("KeycloakContracts2.Realms.Clients.Roles.Composites.Delete.route", expected: 5) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Roles.Composites.Delete.route) }
            Self.record("KeycloakContracts2.Realms.Clients.Roles.Groups.List.route", expected: 5) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Roles.Groups.List.route) }
            Self.record("KeycloakContracts2.Realms.Clients.Roles.Management.Permissions.Get.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Roles.Management.Permissions.Get.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Roles.Management.Permissions.Replace.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.Roles.Management.Permissions.Replace.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.Roles.Users.List.route", expected: 5) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Roles.Users.List.route) }
            Self.record("KeycloakContracts2.Realms.Clients.Roles.List.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Roles.List.route) }
            Self.record("KeycloakContracts2.Realms.Clients.Roles.Create.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Roles.Create.route) }
            Self.record("KeycloakContracts2.Realms.Clients.Roles.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Roles.Get.route) }
            Self.record("KeycloakContracts2.Realms.Clients.Roles.Replace.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Roles.Replace.route) }
            Self.record("KeycloakContracts2.Realms.Clients.Roles.Delete.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Roles.Delete.route) }
            Self.record("KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.Available.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.Available.List.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.Composite.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.Composite.List.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.List.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.List.route) }
            Self.record("KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.Create.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.Create.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.Delete.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.Delete.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.ScopeMappings.Realm.Available.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.ScopeMappings.Realm.Available.List.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.ScopeMappings.Realm.Composite.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts2.Realms.Clients.ScopeMappings.Realm.Composite.List.route)
            }
            Self.record("KeycloakContracts2.Realms.Clients.ScopeMappings.Realm.List.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.ScopeMappings.Realm.List.route) }
            Self.record("KeycloakContracts2.Realms.Clients.ScopeMappings.Realm.Create.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.ScopeMappings.Realm.Create.route) }
            Self.record("KeycloakContracts2.Realms.Clients.ScopeMappings.Realm.Delete.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.ScopeMappings.Realm.Delete.route) }
            Self.record("KeycloakContracts2.Realms.Clients.ScopeMappings.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.ScopeMappings.Get.route) }
            Self.record("KeycloakContracts2.Realms.Clients.ServiceAccountUser.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.ServiceAccountUser.Get.route) }
            Self.record("KeycloakContracts2.Realms.Clients.SessionCount.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.SessionCount.Get.route) }
            Self.record("KeycloakContracts2.Realms.Clients.TestNodesAvailable.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.TestNodesAvailable.Get.route) }
            Self.record("KeycloakContracts2.Realms.Clients.UserSessions.List.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.UserSessions.List.route) }
            Self.record("KeycloakContracts2.Realms.Clients.List.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.Clients.List.route) }
            Self.record("KeycloakContracts2.Realms.Clients.Create.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Create.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("KeycloakContracts2.Realms.Clients.Get.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Get.route) }
            Self.record("KeycloakContracts2.Realms.Clients.Replace.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Replace.route) }
            Self.record("KeycloakContracts2.Realms.Clients.Delete.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.Clients.Delete.route) }
            Self.record("KeycloakContracts2.Realms.Clients.PushRevocation.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.PushRevocation.route) }
            Self.record("KeycloakContracts2.Realms.Clients.RegistrationAccessToken.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Clients.RegistrationAccessToken.route) }
            Self.record("KeycloakContracts2.Realms.ClientsInitialAccess.List.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.ClientsInitialAccess.List.route) }
            Self.record("KeycloakContracts2.Realms.ClientsInitialAccess.Create.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.ClientsInitialAccess.Create.route) }
            Self.record("KeycloakContracts2.Realms.ClientsInitialAccess.Delete.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.ClientsInitialAccess.Delete.route) }
            Self.record("KeycloakContracts2.Realms.Components.SubComponentTypes.List.route", expected: 4) { Benchmark.consume(KeycloakContracts2.Realms.Components.SubComponentTypes.List.route) }
            Self.record("KeycloakContracts2.Realms.Components.List.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.Components.List.route) }
            Self.record("KeycloakContracts2.Realms.Components.Create.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.Components.Create.route) }
            Self.record("KeycloakContracts2.Realms.Components.Get.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.Components.Get.route) }
            Self.record("KeycloakContracts2.Realms.Components.Replace.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.Components.Replace.route) }
            Self.record("KeycloakContracts2.Realms.Components.Delete.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.Components.Delete.route) }
            Self.record("KeycloakContracts2.Realms.CredentialRegistrators.List.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.CredentialRegistrators.List.route) }
            Self.record("KeycloakContracts2.Realms.DefaultDefaultClientScopes.List.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.DefaultDefaultClientScopes.List.route) }
            Self.record("KeycloakContracts2.Realms.DefaultDefaultClientScopes.Add.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.DefaultDefaultClientScopes.Add.route) }
            Self.record("KeycloakContracts2.Realms.DefaultDefaultClientScopes.Delete.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.DefaultDefaultClientScopes.Delete.route) }
            Self.record("KeycloakContracts2.Realms.DefaultGroups.List.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.DefaultGroups.List.route) }
            Self.record("KeycloakContracts2.Realms.DefaultGroups.Add.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.DefaultGroups.Add.route) }
            Self.record("KeycloakContracts2.Realms.DefaultGroups.Delete.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.DefaultGroups.Delete.route) }
            Self.record("KeycloakContracts2.Realms.DefaultOptionalClientScopes.List.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.DefaultOptionalClientScopes.List.route) }
            Self.record("KeycloakContracts2.Realms.DefaultOptionalClientScopes.Add.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.DefaultOptionalClientScopes.Add.route) }
            Self.record("KeycloakContracts2.Realms.DefaultOptionalClientScopes.Delete.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.DefaultOptionalClientScopes.Delete.route) }
            Self.record("KeycloakContracts2.Realms.Events.Config.Get.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.Events.Config.Get.route) }
            Self.record("KeycloakContracts2.Realms.Events.Config.Replace.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.Events.Config.Replace.route) }
            Self.record("KeycloakContracts2.Realms.Events.List.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.Events.List.route) }
            Self.record("KeycloakContracts2.Realms.Events.Delete.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.Events.Delete.route) }
            Self.record("KeycloakContracts2.Realms.GroupByPath.Get.route", expected: 3) { Benchmark.consume(KeycloakContracts2.Realms.GroupByPath.Get.route) }
        }
    }
#endif
