
import Foundation

struct PopularResponse: Decodable {
    let coins: [PopularCoins]
    let nfts:  [Nft]
    let categories: [Categories]
}

struct PopularCoins: Decodable {
    let item: CoinItem
    
    struct CoinItem: Decodable {
        let id: String
        let symbol: String
    }
}

struct Nft: Decodable {
    let symbol: String
}

struct Categories: Decodable { }
