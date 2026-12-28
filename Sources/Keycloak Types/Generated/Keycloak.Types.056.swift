import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationInvitationRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("organizationId")
        public var organizationId: String?
        public var email: String?
        @Named("firstName")
        public var firstName: String?
        @Named("lastName")
        public var lastName: String?
        @Named("sentDate")
        public var sentDate: Int32?
        @Named("expiresAt")
        public var expiresAt: Int32?
        public var status: Keycloak.OrganizationInvitationRepresentation.Status?
        @Named("inviteLink")
        public var inviteLink: String?

        public init(
            id: String? = nil,
            organizationId: String? = nil,
            email: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            sentDate: Int32? = nil,
            expiresAt: Int32? = nil,
            status: Keycloak.OrganizationInvitationRepresentation.Status? = nil,
            inviteLink: String? = nil
        ) {
            self.id = id
            self.organizationId = organizationId
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.sentDate = sentDate
            self.expiresAt = expiresAt
            self.status = status
            self.inviteLink = inviteLink
        }
    }
}

extension Keycloak.OrganizationInvitationRepresentation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "EXPIRED": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .expired: "EXPIRED"
        case .other(let value): value
        }
    }
}

extension Keycloak.OrganizationInvitationRepresentation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case expired
        case other(String)
    }
}
