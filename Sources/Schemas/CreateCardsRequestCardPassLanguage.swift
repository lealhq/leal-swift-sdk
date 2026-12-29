import Foundation

/// Language of the wording Leal puts on wallet passes. Send null for the default, English. Changing it refreshes installed passes without notifying customers
public enum CreateCardsRequestCardPassLanguage: String, Codable, Hashable, CaseIterable, Sendable {
    case en
    case de
    case es
    case fr
    case it
    case ja
    case pt
}