
import Foundation

struct SearchResponse: Decodable {
    let coins: [SearchCoin]
    let exchanges: [SearchExchange]
    let icos: [String]
    let categories: [SearchCategory]
    let nfts: [Nft]
}

struct SearchCoin: Decodable {
    let id: String
    let name: String
    let apiSymbol: String
    let symbol: String
    let marketCapRank: Int
    let thumb: String
    let large: String

    enum CodingKeys: String, CodingKey {
        case id, name
        case apiSymbol = "api_symbol"
        case symbol
        case marketCapRank = "market_cap_rank"
        case thumb, large
    }
    
    func toCoin() -> Coin {
        return Coin(id: id,
                    symbol: symbol,
                    name: name,
                    image: large,
                    currentPrice: 0,
                    priceChange24h: 0,
                    priceChangePercentage24h: 0)
    }
    
}


struct SearchExchange: Decodable {
    let id: String
    let name: String
    let marketType: String
    let thumb: String
    let large: String

    enum CodingKeys: String, CodingKey {
        case id, name
        case marketType = "market_type"
        case thumb, large
    }
}

struct SearchCategory: Decodable {
    let id: String
    let name: String
}
