#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Keycloak_Contracts_4
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("KeycloakContracts4.Realms.Users.Count.Get.route", expected: 3) { Benchmark.consume(KeycloakContracts4.Realms.Users.Count.Get.route) }
            Self.record("KeycloakContracts4.Realms.Users.Profile.Metadata.Get.route", expected: 3) { Benchmark.consume(KeycloakContracts4.Realms.Users.Profile.Metadata.Get.route) }
            Self.record("KeycloakContracts4.Realms.Users.Profile.Get.route", expected: 3) { Benchmark.consume(KeycloakContracts4.Realms.Users.Profile.Get.route) }
            Self.record("KeycloakContracts4.Realms.Users.Profile.Replace.route", expected: 3) { Benchmark.consume(KeycloakContracts4.Realms.Users.Profile.Replace.route) }
            Self.record("KeycloakContracts4.Realms.Users.ConfiguredUserStorageCredentialTypes.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts4.Realms.Users.ConfiguredUserStorageCredentialTypes.List.route)
            }
            Self.record("KeycloakContracts4.Realms.Users.Consents.List.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.Consents.List.route) }
            Self.record("KeycloakContracts4.Realms.Users.Consents.Delete.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.Consents.Delete.route) }
            Self.record("KeycloakContracts4.Realms.Users.Credentials.MoveAfter.Move.route", expected: 5) { Benchmark.consume(KeycloakContracts4.Realms.Users.Credentials.MoveAfter.Move.route) }
            Self.record("KeycloakContracts4.Realms.Users.Credentials.UserLabel.Replace.route", expected: 5) { Benchmark.consume(KeycloakContracts4.Realms.Users.Credentials.UserLabel.Replace.route) }
            Self.record("KeycloakContracts4.Realms.Users.Credentials.List.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.Credentials.List.route) }
            Self.record("KeycloakContracts4.Realms.Users.Credentials.Delete.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.Credentials.Delete.route) }
            Self.record("KeycloakContracts4.Realms.Users.Credentials.MoveToFirst.route", expected: 5) { Benchmark.consume(KeycloakContracts4.Realms.Users.Credentials.MoveToFirst.route) }
            Self.record("KeycloakContracts4.Realms.Users.DisableCredentialTypes.Disable.route", expected: 4) {
                Benchmark.consume(KeycloakContracts4.Realms.Users.DisableCredentialTypes.Disable.route)
            }
            Self.record("KeycloakContracts4.Realms.Users.ExecuteActionsEmail.Send.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.ExecuteActionsEmail.Send.route) }
            Self.record("KeycloakContracts4.Realms.Users.FederatedIdentity.List.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.FederatedIdentity.List.route) }
            Self.record("KeycloakContracts4.Realms.Users.FederatedIdentity.Create.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.FederatedIdentity.Create.route) }
            Self.record("KeycloakContracts4.Realms.Users.FederatedIdentity.Delete.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.FederatedIdentity.Delete.route) }
            Self.record("KeycloakContracts4.Realms.Users.FederatedIdentityLinks.List.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.FederatedIdentityLinks.List.route) }
            Self.record("KeycloakContracts4.Realms.Users.Groups.Count.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.Groups.Count.Get.route) }
            Self.record("KeycloakContracts4.Realms.Users.Groups.List.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.Groups.List.route) }
            Self.record("KeycloakContracts4.Realms.Users.Groups.Add.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.Groups.Add.route) }
            Self.record("KeycloakContracts4.Realms.Users.Groups.Delete.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.Groups.Delete.route) }
            Self.record("KeycloakContracts4.Realms.Users.OfflineSessions.List.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.OfflineSessions.List.route) }
            Self.record("KeycloakContracts4.Realms.Users.ResetPassword.Replace.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.ResetPassword.Replace.route) }
            Self.record("KeycloakContracts4.Realms.Users.ResetPasswordEmail.Send.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.ResetPasswordEmail.Send.route) }
            Self.record("KeycloakContracts4.Realms.Users.RoleMappings.Clients.Available.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts4.Realms.Users.RoleMappings.Clients.Available.List.route)
            }
            Self.record("KeycloakContracts4.Realms.Users.RoleMappings.Clients.Composite.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts4.Realms.Users.RoleMappings.Clients.Composite.List.route)
            }
            Self.record("KeycloakContracts4.Realms.Users.RoleMappings.Clients.List.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.RoleMappings.Clients.List.route) }
            Self.record("KeycloakContracts4.Realms.Users.RoleMappings.Clients.Create.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.RoleMappings.Clients.Create.route) }
            Self.record("KeycloakContracts4.Realms.Users.RoleMappings.Clients.Delete.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.RoleMappings.Clients.Delete.route) }
            Self.record("KeycloakContracts4.Realms.Users.RoleMappings.Realm.Available.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts4.Realms.Users.RoleMappings.Realm.Available.List.route)
            }
            Self.record("KeycloakContracts4.Realms.Users.RoleMappings.Realm.Composite.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts4.Realms.Users.RoleMappings.Realm.Composite.List.route)
            }
            Self.record("KeycloakContracts4.Realms.Users.RoleMappings.Realm.List.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.RoleMappings.Realm.List.route) }
            Self.record("KeycloakContracts4.Realms.Users.RoleMappings.Realm.Create.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.RoleMappings.Realm.Create.route) }
            Self.record("KeycloakContracts4.Realms.Users.RoleMappings.Realm.Delete.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.RoleMappings.Realm.Delete.route) }
            Self.record("KeycloakContracts4.Realms.Users.RoleMappings.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.RoleMappings.Get.route) }
            Self.record("KeycloakContracts4.Realms.Users.SendVerifyEmail.Send.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.SendVerifyEmail.Send.route) }
            Self.record("KeycloakContracts4.Realms.Users.Sessions.List.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.Sessions.List.route) }
            Self.record("KeycloakContracts4.Realms.Users.UnmanagedAttributes.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.UnmanagedAttributes.Get.route) }
            Self.record("KeycloakContracts4.Realms.Users.List.route", expected: 3) { Benchmark.consume(KeycloakContracts4.Realms.Users.List.route) }
            Self.record("KeycloakContracts4.Realms.Users.Create.route", expected: 3) { Benchmark.consume(KeycloakContracts4.Realms.Users.Create.route) }
            Self.record("KeycloakContracts4.Realms.Users.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.Get.route) }
            Self.record("KeycloakContracts4.Realms.Users.Replace.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.Replace.route) }
            Self.record("KeycloakContracts4.Realms.Users.Delete.route", expected: 3) { Benchmark.consume(KeycloakContracts4.Realms.Users.Delete.route) }
            Self.record("KeycloakContracts4.Realms.Users.Impersonation.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.Impersonation.route) }
            Self.record("KeycloakContracts4.Realms.Users.Logout.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Users.Logout.route) }
            Self.record("KeycloakContracts4.Realms.UsersManagementPermissions.Get.route", expected: 3) { Benchmark.consume(KeycloakContracts4.Realms.UsersManagementPermissions.Get.route) }
            Self.record("KeycloakContracts4.Realms.UsersManagementPermissions.Replace.route", expected: 3) { Benchmark.consume(KeycloakContracts4.Realms.UsersManagementPermissions.Replace.route) }
            Self.record("KeycloakContracts4.Realms.Workflows.Migrate.Create.route", expected: 3) { Benchmark.consume(KeycloakContracts4.Realms.Workflows.Migrate.Create.route) }
            Self.record("KeycloakContracts4.Realms.Workflows.Scheduled.List.route", expected: 3) { Benchmark.consume(KeycloakContracts4.Realms.Workflows.Scheduled.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("KeycloakContracts4.Realms.Workflows.Activate.Run.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Workflows.Activate.Run.route) }
            Self.record("KeycloakContracts4.Realms.Workflows.Deactivate.Run.route", expected: 4) { Benchmark.consume(KeycloakContracts4.Realms.Workflows.Deactivate.Run.route) }
            Self.record("KeycloakContracts4.Realms.Workflows.List.route", expected: 3) { Benchmark.consume(KeycloakContracts4.Realms.Workflows.List.route) }
            Self.record("KeycloakContracts4.Realms.Workflows.Create.route", expected: 3) { Benchmark.consume(KeycloakContracts4.Realms.Workflows.Create.route) }
            Self.record("KeycloakContracts4.Realms.Workflows.Get.route", expected: 3) { Benchmark.consume(KeycloakContracts4.Realms.Workflows.Get.route) }
            Self.record("KeycloakContracts4.Realms.Workflows.Replace.route", expected: 3) { Benchmark.consume(KeycloakContracts4.Realms.Workflows.Replace.route) }
            Self.record("KeycloakContracts4.Realms.Workflows.Delete.route", expected: 3) { Benchmark.consume(KeycloakContracts4.Realms.Workflows.Delete.route) }
        }
    }
#endif
