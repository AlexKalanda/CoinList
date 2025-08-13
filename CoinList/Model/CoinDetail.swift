
import Foundation

struct CoinDetail: Identifiable, Decodable {
    let id: String
    let symbol: String
    let name: String
    let image: ImageData
    let marketData: MarketData
    
    enum CodingKeys: String, CodingKey {
        case id, symbol, name, image
        case marketData = "market_data"
    }
}

struct ImageData: Decodable {
    let thumb: String
    let small: String
    let large: String
}

struct MarketData: Decodable {
    let currentPrice: [String: Double]
    let priceChange24h: Double?
    let priceChangePercentage24h: Double?
    
    enum CodingKeys: String, CodingKey {
        case currentPrice = "current_price"
        case priceChange24h = "price_change_24h"
        case priceChangePercentage24h = "price_change_percentage_24h"
    }
}

extension CoinDetail {
    func toCoin() -> Coin {
        return Coin(
            id: id,
            symbol: symbol,
            name: name,
            image: image.large,
            currentPrice: marketData.currentPrice["usd"] ?? 0.0,
            priceChange24h: marketData.priceChange24h ?? 0.0,
            priceChangePercentage24h: marketData.priceChangePercentage24h ?? 0.0
        )
    }
}
