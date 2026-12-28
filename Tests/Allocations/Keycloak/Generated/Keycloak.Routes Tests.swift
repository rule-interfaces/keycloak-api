#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Keycloak
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("KeycloakContracts.API.Realms.List.route", expected: 2) { Benchmark.consume(KeycloakContracts.API.Realms.List.route) }
            Self.record("KeycloakContracts.API.Realms.Create.route", expected: 2) { Benchmark.consume(KeycloakContracts.API.Realms.Create.route) }
            Self.record("KeycloakContracts.API.Realms.Get.route", expected: 2) { Benchmark.consume(KeycloakContracts.API.Realms.Get.route) }
            Self.record("KeycloakContracts.API.Realms.Replace.route", expected: 2) { Benchmark.consume(KeycloakContracts.API.Realms.Replace.route) }
            Self.record("KeycloakContracts.API.Realms.Delete.route", expected: 2) { Benchmark.consume(KeycloakContracts.API.Realms.Delete.route) }
            Self.record("KeycloakContracts.API.Realms.ClientDescriptionConverter.route", expected: 3) { Benchmark.consume(KeycloakContracts.API.Realms.ClientDescriptionConverter.route) }
            Self.record("KeycloakContracts.API.Realms.LogoutAll.route", expected: 3) { Benchmark.consume(KeycloakContracts.API.Realms.LogoutAll.route) }
            Self.record("KeycloakContracts.API.Realms.PartialExport.route", expected: 3) { Benchmark.consume(KeycloakContracts.API.Realms.PartialExport.route) }
            Self.record("KeycloakContracts.API.Realms.PartialImport.route", expected: 3) { Benchmark.consume(KeycloakContracts.API.Realms.PartialImport.route) }
            Self.record("KeycloakContracts.API.Realms.PushRevocation.route", expected: 3) { Benchmark.consume(KeycloakContracts.API.Realms.PushRevocation.route) }
            Self.record("KeycloakContracts.API.Realms.TestSmtpConnection.route", expected: 3) { Benchmark.consume(KeycloakContracts.API.Realms.TestSmtpConnection.route) }
        }
    }
#endif
