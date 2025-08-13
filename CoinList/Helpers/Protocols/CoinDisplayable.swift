
import Foundation

protocol CoinDisplayable {
    var displayId: String { get }
    var displaySymbol: String { get }
    var displayName: String { get }
    var displayImage: String { get }
    var displayCurrentPrice: Double { get }
    var displayPriceChange24h: Double { get }
    var displayPriceChangePercentage24h: Double { get }
}
