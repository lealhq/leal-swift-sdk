import Foundation

public struct CreateCardsRequestCard: Codable, Hashable, Sendable {
    /// Apple Wallet layout. 'poster' is iOS 27's full-bleed layout; older iPhones show the store card. Defaults to 'store_card'
    public let applePassStyle: CreateCardsRequestCardApplePassStyle?
    /// Up to two extra front-of-pass fields. Blank values are ignored.
    public let auxiliaryFields: [String]?
    /// Hex colour for the card background (e.g. '#6B4226')
    public let cardColor: String?
    /// Card expiry timestamp (ISO 8601)
    public let expiresAt: String?
    /// Up to two buttons, shown as Featured Actions under the iOS 27 poster and as links in Google Wallet. Send an empty array to remove them.
    public let featuredActions: [String]?
    /// How the logo sits on Google Wallet. Defaults to 'round'
    public let googleLogoStyle: CreateCardsRequestCardGoogleLogoStyle?
    /// Optional header text displayed on the card
    public let headerText: String?
    /// Number of stamps pre-filled on new customer cards (must be >= 0 and < stamps_required)
    public let initialStamps: Int?
    /// Card name (e.g. 'Coffee Loyalty Card')
    public let name: String
    /// Language of the wording Leal puts on wallet passes. Send null for the default, English. Changing it refreshes installed passes without notifying customers
    public let passLanguage: CreateCardsRequestCardPassLanguage?
    /// What the wallet pass QR holds. Defaults to 'link' for new cards
    public let qrStyle: CreateCardsRequestCardQrStyle?
    /// Stamps the invited friend gets on their first stamped visit (>= 0 and < stamps_required, default 1)
    public let refereeStamps: Double?
    /// Let customers invite friends from the back of their pass (default false)
    public let referralsEnabled: Bool?
    /// Stamps the inviting customer gets when the friend's first visit is stamped (>= 0 and < stamps_required, default 1)
    public let referrerStamps: Double?
    /// Whether wallet passes show the member name field
    public let showMemberField: Bool?
    /// Whether wallet passes show the stamps-to-reward field
    public let showStampsToRewardField: Bool?
    /// Hex colour for stamp backgrounds
    public let stampBackgroundColor: String?
    /// Hex colour for stamp icons
    public let stampColor: String?
    /// Stamp icon identifier
    public let stampIcon: String?
    /// Number of stamps needed to complete the card (1–21)
    public let stampsRequired: Int?
    /// Hex colour for the strip (used when strip_type is 'color')
    public let stripColor: String?
    /// Opacity (0–100) of the strip background over the card colour. Defaults to 100, which renders the colour or image exactly as supplied
    public let stripOpacity: Double?
    /// Preset strip image identifier (used when strip_type is 'preset')
    public let stripPreset: String?
    /// Strip image type
    public let stripType: String?
    /// Hex colour for card text
    public let textColor: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        applePassStyle: CreateCardsRequestCardApplePassStyle? = nil,
        auxiliaryFields: [String]? = nil,
        cardColor: String? = nil,
        expiresAt: String? = nil,
        featuredActions: [String]? = nil,
        googleLogoStyle: CreateCardsRequestCardGoogleLogoStyle? = nil,
        headerText: String? = nil,
        initialStamps: Int? = nil,
        name: String,
        passLanguage: CreateCardsRequestCardPassLanguage? = nil,
        qrStyle: CreateCardsRequestCardQrStyle? = nil,
        refereeStamps: Double? = nil,
        referralsEnabled: Bool? = nil,
        referrerStamps: Double? = nil,
        showMemberField: Bool? = nil,
        showStampsToRewardField: Bool? = nil,
        stampBackgroundColor: String? = nil,
        stampColor: String? = nil,
        stampIcon: String? = nil,
        stampsRequired: Int? = nil,
        stripColor: String? = nil,
        stripOpacity: Double? = nil,
        stripPreset: String? = nil,
        stripType: String? = nil,
        textColor: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.applePassStyle = applePassStyle
        self.auxiliaryFields = auxiliaryFields
        self.cardColor = cardColor
        self.expiresAt = expiresAt
        self.featuredActions = featuredActions
        self.googleLogoStyle = googleLogoStyle
        self.headerText = headerText
        self.initialStamps = initialStamps
        self.name = name
        self.passLanguage = passLanguage
        self.qrStyle = qrStyle
        self.refereeStamps = refereeStamps
        self.referralsEnabled = referralsEnabled
        self.referrerStamps = referrerStamps
        self.showMemberField = showMemberField
        self.showStampsToRewardField = showStampsToRewardField
        self.stampBackgroundColor = stampBackgroundColor
        self.stampColor = stampColor
        self.stampIcon = stampIcon
        self.stampsRequired = stampsRequired
        self.stripColor = stripColor
        self.stripOpacity = stripOpacity
        self.stripPreset = stripPreset
        self.stripType = stripType
        self.textColor = textColor
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.applePassStyle = try container.decodeIfPresent(CreateCardsRequestCardApplePassStyle.self, forKey: .applePassStyle)
        self.auxiliaryFields = try container.decodeIfPresent([String].self, forKey: .auxiliaryFields)
        self.cardColor = try container.decodeIfPresent(String.self, forKey: .cardColor)
        self.expiresAt = try container.decodeIfPresent(String.self, forKey: .expiresAt)
        self.featuredActions = try container.decodeIfPresent([String].self, forKey: .featuredActions)
        self.googleLogoStyle = try container.decodeIfPresent(CreateCardsRequestCardGoogleLogoStyle.self, forKey: .googleLogoStyle)
        self.headerText = try container.decodeIfPresent(String.self, forKey: .headerText)
        self.initialStamps = try container.decodeIfPresent(Int.self, forKey: .initialStamps)
        self.name = try container.decode(String.self, forKey: .name)
        self.passLanguage = try container.decodeIfPresent(CreateCardsRequestCardPassLanguage.self, forKey: .passLanguage)
        self.qrStyle = try container.decodeIfPresent(CreateCardsRequestCardQrStyle.self, forKey: .qrStyle)
        self.refereeStamps = try container.decodeIfPresent(Double.self, forKey: .refereeStamps)
        self.referralsEnabled = try container.decodeIfPresent(Bool.self, forKey: .referralsEnabled)
        self.referrerStamps = try container.decodeIfPresent(Double.self, forKey: .referrerStamps)
        self.showMemberField = try container.decodeIfPresent(Bool.self, forKey: .showMemberField)
        self.showStampsToRewardField = try container.decodeIfPresent(Bool.self, forKey: .showStampsToRewardField)
        self.stampBackgroundColor = try container.decodeIfPresent(String.self, forKey: .stampBackgroundColor)
        self.stampColor = try container.decodeIfPresent(String.self, forKey: .stampColor)
        self.stampIcon = try container.decodeIfPresent(String.self, forKey: .stampIcon)
        self.stampsRequired = try container.decodeIfPresent(Int.self, forKey: .stampsRequired)
        self.stripColor = try container.decodeIfPresent(String.self, forKey: .stripColor)
        self.stripOpacity = try container.decodeIfPresent(Double.self, forKey: .stripOpacity)
        self.stripPreset = try container.decodeIfPresent(String.self, forKey: .stripPreset)
        self.stripType = try container.decodeIfPresent(String.self, forKey: .stripType)
        self.textColor = try container.decodeIfPresent(String.self, forKey: .textColor)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.applePassStyle, forKey: .applePassStyle)
        try container.encodeIfPresent(self.auxiliaryFields, forKey: .auxiliaryFields)
        try container.encodeIfPresent(self.cardColor, forKey: .cardColor)
        try container.encodeIfPresent(self.expiresAt, forKey: .expiresAt)
        try container.encodeIfPresent(self.featuredActions, forKey: .featuredActions)
        try container.encodeIfPresent(self.googleLogoStyle, forKey: .googleLogoStyle)
        try container.encodeIfPresent(self.headerText, forKey: .headerText)
        try container.encodeIfPresent(self.initialStamps, forKey: .initialStamps)
        try container.encode(self.name, forKey: .name)
        try container.encodeIfPresent(self.passLanguage, forKey: .passLanguage)
        try container.encodeIfPresent(self.qrStyle, forKey: .qrStyle)
        try container.encodeIfPresent(self.refereeStamps, forKey: .refereeStamps)
        try container.encodeIfPresent(self.referralsEnabled, forKey: .referralsEnabled)
        try container.encodeIfPresent(self.referrerStamps, forKey: .referrerStamps)
        try container.encodeIfPresent(self.showMemberField, forKey: .showMemberField)
        try container.encodeIfPresent(self.showStampsToRewardField, forKey: .showStampsToRewardField)
        try container.encodeIfPresent(self.stampBackgroundColor, forKey: .stampBackgroundColor)
        try container.encodeIfPresent(self.stampColor, forKey: .stampColor)
        try container.encodeIfPresent(self.stampIcon, forKey: .stampIcon)
        try container.encodeIfPresent(self.stampsRequired, forKey: .stampsRequired)
        try container.encodeIfPresent(self.stripColor, forKey: .stripColor)
        try container.encodeIfPresent(self.stripOpacity, forKey: .stripOpacity)
        try container.encodeIfPresent(self.stripPreset, forKey: .stripPreset)
        try container.encodeIfPresent(self.stripType, forKey: .stripType)
        try container.encodeIfPresent(self.textColor, forKey: .textColor)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case applePassStyle = "apple_pass_style"
        case auxiliaryFields = "auxiliary_fields"
        case cardColor = "card_color"
        case expiresAt = "expires_at"
        case featuredActions = "featured_actions"
        case googleLogoStyle = "google_logo_style"
        case headerText = "header_text"
        case initialStamps = "initial_stamps"
        case name
        case passLanguage = "pass_language"
        case qrStyle = "qr_style"
        case refereeStamps = "referee_stamps"
        case referralsEnabled = "referrals_enabled"
        case referrerStamps = "referrer_stamps"
        case showMemberField = "show_member_field"
        case showStampsToRewardField = "show_stamps_to_reward_field"
        case stampBackgroundColor = "stamp_background_color"
        case stampColor = "stamp_color"
        case stampIcon = "stamp_icon"
        case stampsRequired = "stamps_required"
        case stripColor = "strip_color"
        case stripOpacity = "strip_opacity"
        case stripPreset = "strip_preset"
        case stripType = "strip_type"
        case textColor = "text_color"
    }
}