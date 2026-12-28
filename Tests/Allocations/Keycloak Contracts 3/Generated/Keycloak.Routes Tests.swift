#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Keycloak_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("KeycloakContracts3.Realms.Groups.Count.Get.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Groups.Count.Get.route) }
            Self.record("KeycloakContracts3.Realms.Groups.Children.List.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Groups.Children.List.route) }
            Self.record("KeycloakContracts3.Realms.Groups.Children.Create.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Groups.Children.Create.route) }
            Self.record("KeycloakContracts3.Realms.Groups.Management.Permissions.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Groups.Management.Permissions.Get.route) }
            Self.record("KeycloakContracts3.Realms.Groups.Management.Permissions.Replace.route", expected: 4) {
                Benchmark.consume(KeycloakContracts3.Realms.Groups.Management.Permissions.Replace.route)
            }
            Self.record("KeycloakContracts3.Realms.Groups.Members.List.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Groups.Members.List.route) }
            Self.record("KeycloakContracts3.Realms.Groups.RoleMappings.Clients.Available.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.Groups.RoleMappings.Clients.Available.List.route)
            }
            Self.record("KeycloakContracts3.Realms.Groups.RoleMappings.Clients.Composite.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.Groups.RoleMappings.Clients.Composite.List.route)
            }
            Self.record("KeycloakContracts3.Realms.Groups.RoleMappings.Clients.List.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Groups.RoleMappings.Clients.List.route) }
            Self.record("KeycloakContracts3.Realms.Groups.RoleMappings.Clients.Create.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Groups.RoleMappings.Clients.Create.route) }
            Self.record("KeycloakContracts3.Realms.Groups.RoleMappings.Clients.Delete.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Groups.RoleMappings.Clients.Delete.route) }
            Self.record("KeycloakContracts3.Realms.Groups.RoleMappings.Realm.Available.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts3.Realms.Groups.RoleMappings.Realm.Available.List.route)
            }
            Self.record("KeycloakContracts3.Realms.Groups.RoleMappings.Realm.Composite.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts3.Realms.Groups.RoleMappings.Realm.Composite.List.route)
            }
            Self.record("KeycloakContracts3.Realms.Groups.RoleMappings.Realm.List.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Groups.RoleMappings.Realm.List.route) }
            Self.record("KeycloakContracts3.Realms.Groups.RoleMappings.Realm.Create.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Groups.RoleMappings.Realm.Create.route) }
            Self.record("KeycloakContracts3.Realms.Groups.RoleMappings.Realm.Delete.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Groups.RoleMappings.Realm.Delete.route) }
            Self.record("KeycloakContracts3.Realms.Groups.RoleMappings.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Groups.RoleMappings.Get.route) }
            Self.record("KeycloakContracts3.Realms.Groups.List.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Groups.List.route) }
            Self.record("KeycloakContracts3.Realms.Groups.Create.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Groups.Create.route) }
            Self.record("KeycloakContracts3.Realms.Groups.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Groups.Get.route) }
            Self.record("KeycloakContracts3.Realms.Groups.Replace.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Groups.Replace.route) }
            Self.record("KeycloakContracts3.Realms.Groups.Delete.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Groups.Delete.route) }
            Self.record("KeycloakContracts3.Realms.IdentityProvider.ImportConfig.Create.route", expected: 4) {
                Benchmark.consume(KeycloakContracts3.Realms.IdentityProvider.ImportConfig.Create.route)
            }
            Self.record("KeycloakContracts3.Realms.IdentityProvider.ImportConfig.CreateMultipart.route", expected: 4) {
                Benchmark.consume(KeycloakContracts3.Realms.IdentityProvider.ImportConfig.CreateMultipart.route)
            }
            Self.record("KeycloakContracts3.Realms.IdentityProvider.Instances.Export.Get.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.IdentityProvider.Instances.Export.Get.route)
            }
            Self.record("KeycloakContracts3.Realms.IdentityProvider.Instances.Management.Permissions.Get.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.IdentityProvider.Instances.Management.Permissions.Get.route)
            }
            Self.record("KeycloakContracts3.Realms.IdentityProvider.Instances.Management.Permissions.Replace.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.IdentityProvider.Instances.Management.Permissions.Replace.route)
            }
            Self.record("KeycloakContracts3.Realms.IdentityProvider.Instances.MapperTypes.Get.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.IdentityProvider.Instances.MapperTypes.Get.route)
            }
            Self.record("KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.List.route)
            }
            Self.record("KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.Create.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.Create.route)
            }
            Self.record("KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.Get.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.Get.route)
            }
            Self.record("KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.Replace.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.Replace.route)
            }
            Self.record("KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.Delete.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.Delete.route)
            }
            Self.record("KeycloakContracts3.Realms.IdentityProvider.Instances.ReloadKeys.Get.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.IdentityProvider.Instances.ReloadKeys.Get.route)
            }
            Self.record("KeycloakContracts3.Realms.IdentityProvider.Instances.List.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.IdentityProvider.Instances.List.route) }
            Self.record("KeycloakContracts3.Realms.IdentityProvider.Instances.Create.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.IdentityProvider.Instances.Create.route) }
            Self.record("KeycloakContracts3.Realms.IdentityProvider.Instances.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.IdentityProvider.Instances.Get.route) }
            Self.record("KeycloakContracts3.Realms.IdentityProvider.Instances.Replace.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.IdentityProvider.Instances.Replace.route) }
            Self.record("KeycloakContracts3.Realms.IdentityProvider.Instances.Delete.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.IdentityProvider.Instances.Delete.route) }
            Self.record("KeycloakContracts3.Realms.IdentityProvider.Providers.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.IdentityProvider.Providers.Get.route) }
            Self.record("KeycloakContracts3.Realms.IdentityProvider.UploadCertificate.Create.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.IdentityProvider.UploadCertificate.Create.route)
            }
            Self.record("KeycloakContracts3.Realms.Keys.Get.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Keys.Get.route) }
            Self.record("KeycloakContracts3.Realms.Localization.List.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Localization.List.route) }
            Self.record("KeycloakContracts3.Realms.Localization.GetRealmLocaleQuery.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Localization.GetRealmLocaleQuery.route) }
            Self.record("KeycloakContracts3.Realms.Localization.Update.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Localization.Update.route) }
            Self.record("KeycloakContracts3.Realms.Localization.DeleteRealmLocale.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Localization.DeleteRealmLocale.route) }
            Self.record("KeycloakContracts3.Realms.Localization.GetRealmLocaleKey.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Localization.GetRealmLocaleKey.route) }
            Self.record("KeycloakContracts3.Realms.Localization.Replace.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Localization.Replace.route) }
            Self.record("KeycloakContracts3.Realms.Localization.DeleteRealmLocaleKey.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Localization.DeleteRealmLocaleKey.route) }
            Self.record("KeycloakContracts3.Realms.Localization.UpdateMultipart.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Localization.UpdateMultipart.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("KeycloakContracts3.Realms.Organizations.Count.Get.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Count.Get.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.Members.Organizations.ListRealmMemberId.route", expected: 4) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.Members.Organizations.ListRealmMemberId.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.Members.Organizations.ListRealmOrgId.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.Members.Organizations.ListRealmOrgId.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.Members.Count.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Members.Count.Get.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.Members.InviteExistingUser.Create.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.Members.InviteExistingUser.Create.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.Members.InviteUser.Create.route", expected: 4) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.Members.InviteUser.Create.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.Members.Groups.List.route", expected: 5) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Members.Groups.List.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.Members.MembershipType.Replace.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.Members.MembershipType.Replace.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.Members.List.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Members.List.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.Members.Create.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Members.Create.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.Members.Get.route", expected: 5) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Members.Get.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.Members.Delete.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Members.Delete.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.Groups.GroupByPath.Get.route", expected: 4) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.Groups.GroupByPath.Get.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.Groups.Children.List.route", expected: 6) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Groups.Children.List.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.Groups.Children.Create.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.Groups.Children.Create.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.Groups.Members.List.route", expected: 6) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Groups.Members.List.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.Groups.Members.Add.route", expected: 5) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Groups.Members.Add.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.Groups.Members.Delete.route", expected: 5) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Groups.Members.Delete.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Clients.Available.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Clients.Available.List.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Clients.Composite.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Clients.Composite.List.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Clients.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Clients.List.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Clients.Create.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Clients.Create.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Clients.Delete.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Clients.Delete.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Realm.Available.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Realm.Available.List.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Realm.Composite.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Realm.Composite.List.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Realm.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Realm.List.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Realm.Create.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Realm.Create.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Realm.Delete.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Realm.Delete.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Get.route", expected: 6) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Get.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.Groups.List.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Groups.List.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.Groups.Create.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Groups.Create.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.Groups.Get.route", expected: 5) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Groups.Get.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.Groups.Replace.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Groups.Replace.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.Groups.Delete.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Groups.Delete.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.IdentityProviders.Groups.List.route", expected: 5) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.IdentityProviders.Groups.List.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.IdentityProviders.List.route", expected: 4) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.IdentityProviders.List.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.IdentityProviders.Create.route", expected: 4) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.IdentityProviders.Create.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.IdentityProviders.Get.route", expected: 5) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.IdentityProviders.Get.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.IdentityProviders.Replace.route", expected: 4) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.IdentityProviders.Replace.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.IdentityProviders.Delete.route", expected: 4) {
                Benchmark.consume(KeycloakContracts3.Realms.Organizations.IdentityProviders.Delete.route)
            }
            Self.record("KeycloakContracts3.Realms.Organizations.Invitations.List.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Invitations.List.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.Invitations.Get.route", expected: 5) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Invitations.Get.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.Invitations.Delete.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Invitations.Delete.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.Invitations.Resend.route", expected: 5) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Invitations.Resend.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.List.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.List.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.Create.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Create.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Get.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.Replace.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Replace.route) }
            Self.record("KeycloakContracts3.Realms.Organizations.Delete.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Organizations.Delete.route) }
            Self.record("KeycloakContracts3.Realms.Roles.Composites.Clients.List.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Roles.Composites.Clients.List.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("KeycloakContracts3.Realms.Roles.Composites.Realm.List.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Roles.Composites.Realm.List.route) }
            Self.record("KeycloakContracts3.Realms.Roles.Composites.List.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Roles.Composites.List.route) }
            Self.record("KeycloakContracts3.Realms.Roles.Composites.Create.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Roles.Composites.Create.route) }
            Self.record("KeycloakContracts3.Realms.Roles.Composites.Delete.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Roles.Composites.Delete.route) }
            Self.record("KeycloakContracts3.Realms.Roles.Groups.List.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Roles.Groups.List.route) }
            Self.record("KeycloakContracts3.Realms.Roles.Management.Permissions.Get.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Roles.Management.Permissions.Get.route) }
            Self.record("KeycloakContracts3.Realms.Roles.Management.Permissions.Replace.route", expected: 4) {
                Benchmark.consume(KeycloakContracts3.Realms.Roles.Management.Permissions.Replace.route)
            }
            Self.record("KeycloakContracts3.Realms.Roles.Users.List.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.Roles.Users.List.route) }
            Self.record("KeycloakContracts3.Realms.Roles.List.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Roles.List.route) }
            Self.record("KeycloakContracts3.Realms.Roles.Create.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Roles.Create.route) }
            Self.record("KeycloakContracts3.Realms.Roles.Get.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Roles.Get.route) }
            Self.record("KeycloakContracts3.Realms.Roles.Replace.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Roles.Replace.route) }
            Self.record("KeycloakContracts3.Realms.Roles.Delete.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Roles.Delete.route) }
            Self.record("KeycloakContracts3.Realms.RolesById.Composites.Clients.List.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.RolesById.Composites.Clients.List.route) }
            Self.record("KeycloakContracts3.Realms.RolesById.Composites.Realm.List.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.RolesById.Composites.Realm.List.route) }
            Self.record("KeycloakContracts3.Realms.RolesById.Composites.List.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.RolesById.Composites.List.route) }
            Self.record("KeycloakContracts3.Realms.RolesById.Composites.Create.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.RolesById.Composites.Create.route) }
            Self.record("KeycloakContracts3.Realms.RolesById.Composites.Delete.route", expected: 4) { Benchmark.consume(KeycloakContracts3.Realms.RolesById.Composites.Delete.route) }
            Self.record("KeycloakContracts3.Realms.RolesById.Management.Permissions.Get.route", expected: 4) {
                Benchmark.consume(KeycloakContracts3.Realms.RolesById.Management.Permissions.Get.route)
            }
            Self.record("KeycloakContracts3.Realms.RolesById.Management.Permissions.Replace.route", expected: 4) {
                Benchmark.consume(KeycloakContracts3.Realms.RolesById.Management.Permissions.Replace.route)
            }
            Self.record("KeycloakContracts3.Realms.RolesById.Get.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.RolesById.Get.route) }
            Self.record("KeycloakContracts3.Realms.RolesById.Replace.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.RolesById.Replace.route) }
            Self.record("KeycloakContracts3.Realms.RolesById.Delete.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.RolesById.Delete.route) }
            Self.record("KeycloakContracts3.Realms.Sessions.Delete.route", expected: 3) { Benchmark.consume(KeycloakContracts3.Realms.Sessions.Delete.route) }
        }
    }
#endif
