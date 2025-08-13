
import Foundation

struct Coin: Identifiable, Decodable {
    let id: String
    let symbol: String
    let name: String
    let image: String
    let currentPrice: Double? // текущая цена
    let priceChange24h: Double? /// Изменение цены за 24 часа
    let priceChangePercentage24h: Double? /// Процент изменения цены за 24 часа
    
    enum CodingKeys: String, CodingKey {
        case id, symbol, name, image
        case currentPrice = "current_price"
        case priceChange24h = "price_change_24h"
        case priceChangePercentage24h = "price_change_percentage_24h"
    }
    
}

extension Coin: CoinDisplayable {
    var displayId: String { id }
    var displaySymbol: String { symbol }
    var displayName: String { name }
    var displayImage: String { image }
    var displayCurrentPrice: Double { currentPrice ?? 0 }
    var displayPriceChange24h: Double { priceChange24h ?? 0 }
    var displayPriceChangePercentage24h: Double { priceChangePercentage24h ?? 0 }
}
