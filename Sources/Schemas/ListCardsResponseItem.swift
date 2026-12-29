import Foundation

public struct ListCardsResponseItem: Codable, Hashable, Sendable {
    /// Apple Wallet layout: 'store_card' (the classic layout) or 'poster' (iOS 27 full-bleed artwork; iPhones on iOS 26 or earlier show the store card)
    public let applePassStyle: String
    /// ISO 8601 timestamp when the card was archived, or null if active
    public let archivedAt: String
    /// Up to two extra front-of-pass fields
    public let auxiliaryFields: [String]
    /// Hex colour for the card background (e.g. '#6B4226')
    public let cardColor: String
    /// ISO 8601 creation timestamp
    public let createdAt: String
    /// Number of customer card instances issued
    public let customerCardsCount: Int
    /// ISO 8601 timestamp when the card expires, or null if it does not expire
    public let expiresAt: String
    /// Up to two buttons: Featured Actions under the iOS 27 poster, and links under the pass in Google Wallet
    public let featuredActions: [String]
    /// How the logo sits on Google Wallet: 'round' (the square icon in a circle, with the store name) or 'wide' (the logo in place of the circle and store name)
    public let googleLogoStyle: String
    public let googleWallet: ListCardsResponseItemGoogleWallet
    /// Optional header text displayed on the card
    public let headerText: String
    /// Unique card ID
    public let id: Int
    /// Number of stamps pre-filled on new customer cards (0 to stamps_required - 1)
    public let initialStamps: Int
    /// Card name (e.g. 'Coffee Loyalty Card')
    public let name: String
    /// Language of the wording Leal puts on wallet passes ('Stamps', 'Next reward' and so on): 'en', 'de', 'es', 'fr', 'it', 'ja' or 'pt'. Null means English. Text you supply (header, fields, rewards) is never translated
    public let passLanguage: String
    /// What the wallet pass QR holds: 'link' (the customer's invite link with the card code after the #, readable by the Leal scanner and by `search`) or 'code' (the bare card code). Cards created before referrals use 'code'
    public let qrStyle: String
    /// Stamps the invited friend gets when the referral pays out
    public let refereeStamps: Double
    /// Whether customers can invite friends from the back of their pass. A referral pays out when the store first stamps the friend's card for a visit (a scan, or the API/POS), never for signing up
    public let referralsEnabled: Bool
    /// Stamps the inviting customer gets when the referral pays out
    public let referrerStamps: Double
    /// Number of rewards defined for this card
    public let rewardsCount: Int
    /// Whether wallet passes show the member name field
    public let showMemberField: Bool
    /// Whether wallet passes show the stamps-to-reward field
    public let showStampsToRewardField: Bool
    /// Hex colour for stamp backgrounds
    public let stampBackgroundColor: String
    /// Hex colour for stamp icons
    public let stampColor: String
    /// Icon used for stamps (e.g. 'coffee', 'heart', 'star')
    public let stampIcon: String
    /// Number of stamps needed to complete the card (1–21)
    public let stampsRequired: Int
    /// Hex colour for the strip (when strip_type is 'color')
    public let stripColor: String
    /// Opacity (0–100) of the strip background over the card colour, for a colour, an uploaded image or a preset alike. 100 renders the colour or image exactly as supplied; lower values let the card colour show through
    public let stripOpacity: Double
    /// Preset strip image identifier (when strip_type is 'preset')
    public let stripPreset: String
    /// Strip image type: 'color', 'image', or 'preset'
    public let stripType: String
    /// Hex colour for card text
    public let textColor: String
    /// ISO 8601 last-update timestamp
    public let updatedAt: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        applePassStyle: String,
        archivedAt: String,
        auxiliaryFields: [String],
        cardColor: String,
        createdAt: String,
        customerCardsCount: Int,
        expiresAt: String,
        featuredActions: [String],
        googleLogoStyle: String,
        googleWallet: ListCardsResponseItemGoogleWallet,
        headerText: String,
        id: Int,
        initialStamps: Int,
        name: String,
        passLanguage: String,
        qrStyle: String,
        refereeStamps: Double,
        referralsEnabled: Bool,
        referrerStamps: Double,
        rewardsCount: Int,
        showMemberField: Bool,
        showStampsToRewardField: Bool,
        stampBackgroundColor: String,
        stampColor: String,
        stampIcon: String,
        stampsRequired: Int,
        stripColor: String,
        stripOpacity: Double,
        stripPreset: String,
        stripType: String,
        textColor: String,
        updatedAt: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.applePassStyle = applePassStyle
        self.archivedAt = archivedAt
        self.auxiliaryFields = auxiliaryFields
        self.cardColor = cardColor
        self.createdAt = createdAt
        self.customerCardsCount = customerCardsCount
        self.expiresAt = expiresAt
        self.featuredActions = featuredActions
        self.googleLogoStyle = googleLogoStyle
        self.googleWallet = googleWallet
        self.headerText = headerText
        self.id = id
        self.initialStamps = initialStamps
        self.name = name
        self.passLanguage = passLanguage
        self.qrStyle = qrStyle
        self.refereeStamps = refereeStamps
        self.referralsEnabled = referralsEnabled
        self.referrerStamps = referrerStamps
        self.rewardsCount = rewardsCount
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
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.applePassStyle = try container.decode(String.self, forKey: .applePassStyle)
        self.archivedAt = try container.decode(String.self, forKey: .archivedAt)
        self.auxiliaryFields = try container.decode([String].self, forKey: .auxiliaryFields)
        self.cardColor = try container.decode(String.self, forKey: .cardColor)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.customerCardsCount = try container.decode(Int.self, forKey: .customerCardsCount)
        self.expiresAt = try container.decode(String.self, forKey: .expiresAt)
        self.featuredActions = try container.decode([String].self, forKey: .featuredActions)
        self.googleLogoStyle = try container.decode(String.self, forKey: .googleLogoStyle)
        self.googleWallet = try container.decode(ListCardsResponseItemGoogleWallet.self, forKey: .googleWallet)
        self.headerText = try container.decode(String.self, forKey: .headerText)
        self.id = try container.decode(Int.self, forKey: .id)
        self.initialStamps = try container.decode(Int.self, forKey: .initialStamps)
        self.name = try container.decode(String.self, forKey: .name)
        self.passLanguage = try container.decode(String.self, forKey: .passLanguage)
        self.qrStyle = try container.decode(String.self, forKey: .qrStyle)
        self.refereeStamps = try container.decode(Double.self, forKey: .refereeStamps)
        self.referralsEnabled = try container.decode(Bool.self, forKey: .referralsEnabled)
        self.referrerStamps = try container.decode(Double.self, forKey: .referrerStamps)
        self.rewardsCount = try container.decode(Int.self, forKey: .rewardsCount)
        self.showMemberField = try container.decode(Bool.self, forKey: .showMemberField)
        self.showStampsToRewardField = try container.decode(Bool.self, forKey: .showStampsToRewardField)
        self.stampBackgroundColor = try container.decode(String.self, forKey: .stampBackgroundColor)
        self.stampColor = try container.decode(String.self, forKey: .stampColor)
        self.stampIcon = try container.decode(String.self, forKey: .stampIcon)
        self.stampsRequired = try container.decode(Int.self, forKey: .stampsRequired)
        self.stripColor = try container.decode(String.self, forKey: .stripColor)
        self.stripOpacity = try container.decode(Double.self, forKey: .stripOpacity)
        self.stripPreset = try container.decode(String.self, forKey: .stripPreset)
        self.stripType = try container.decode(String.self, forKey: .stripType)
        self.textColor = try container.decode(String.self, forKey: .textColor)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.applePassStyle, forKey: .applePassStyle)
        try container.encode(self.archivedAt, forKey: .archivedAt)
        try container.encode(self.auxiliaryFields, forKey: .auxiliaryFields)
        try container.encode(self.cardColor, forKey: .cardColor)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.customerCardsCount, forKey: .customerCardsCount)
        try container.encode(self.expiresAt, forKey: .expiresAt)
        try container.encode(self.featuredActions, forKey: .featuredActions)
        try container.encode(self.googleLogoStyle, forKey: .googleLogoStyle)
        try container.encode(self.googleWallet, forKey: .googleWallet)
        try container.encode(self.headerText, forKey: .headerText)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.initialStamps, forKey: .initialStamps)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.passLanguage, forKey: .passLanguage)
        try container.encode(self.qrStyle, forKey: .qrStyle)
        try container.encode(self.refereeStamps, forKey: .refereeStamps)
        try container.encode(self.referralsEnabled, forKey: .referralsEnabled)
        try container.encode(self.referrerStamps, forKey: .referrerStamps)
        try container.encode(self.rewardsCount, forKey: .rewardsCount)
        try container.encode(self.showMemberField, forKey: .showMemberField)
        try container.encode(self.showStampsToRewardField, forKey: .showStampsToRewardField)
        try container.encode(self.stampBackgroundColor, forKey: .stampBackgroundColor)
        try container.encode(self.stampColor, forKey: .stampColor)
        try container.encode(self.stampIcon, forKey: .stampIcon)
        try container.encode(self.stampsRequired, forKey: .stampsRequired)
        try container.encode(self.stripColor, forKey: .stripColor)
        try container.encode(self.stripOpacity, forKey: .stripOpacity)
        try container.encode(self.stripPreset, forKey: .stripPreset)
        try container.encode(self.stripType, forKey: .stripType)
        try container.encode(self.textColor, forKey: .textColor)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case applePassStyle = "apple_pass_style"
        case archivedAt = "archived_at"
        case auxiliaryFields = "auxiliary_fields"
        case cardColor = "card_color"
        case createdAt = "created_at"
        case customerCardsCount = "customer_cards_count"
        case expiresAt = "expires_at"
        case featuredActions = "featured_actions"
        case googleLogoStyle = "google_logo_style"
        case googleWallet = "google_wallet"
        case headerText = "header_text"
        case id
        case initialStamps = "initial_stamps"
        case name
        case passLanguage = "pass_language"
        case qrStyle = "qr_style"
        case refereeStamps = "referee_stamps"
        case referralsEnabled = "referrals_enabled"
        case referrerStamps = "referrer_stamps"
        case rewardsCount = "rewards_count"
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
        case updatedAt = "updated_at"
    }
}