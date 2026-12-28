import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User {
    public struct ResetPassword: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm.User {
    public var resetPassword: Keycloak.Path.Realm.User.ResetPassword { .init(contract: contract, realmHeld: realmHeld, userId: userId) }
}

extension Keycloak.Path.Realm.User.ResetPassword {
    public func replace(
        id: String? = nil,
        type: String? = nil,
        userLabel: String? = nil,
        createdDate: Int64? = nil,
        secretData: String? = nil,
        credentialData: String? = nil,
        priority: Int32? = nil,
        value: String? = nil,
        temporary: Bool? = nil,
        device: String? = nil,
        hashedSaltedValue: String? = nil,
        salt: String? = nil,
        hashIterations: Int32? = nil,
        counter: Int32? = nil,
        algorithm: String? = nil,
        digits: Int32? = nil,
        period: Int32? = nil,
        config: [String: [String]]? = nil,
        federationLink: String? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.users.resetPassword.replace(
            realm: self.realmHeld,
            userId: self.userId,
            KeycloakContracts4.Realms.Users.ResetPassword.Request.Replace(
                id: id,
                type: type,
                userLabel: userLabel,
                createdDate: createdDate,
                secretData: secretData,
                credentialData: credentialData,
                priority: priority,
                value: value,
                temporary: temporary,
                device: device,
                hashedSaltedValue: hashedSaltedValue,
                salt: salt,
                hashIterations: hashIterations,
                counter: counter,
                algorithm: algorithm,
                digits: digits,
                period: period,
                config: config,
                federationLink: federationLink
            )
        )
    }
}
