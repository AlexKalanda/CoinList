
import Foundation

final class ParsingService {
    static let shared = ParsingService(); private init() { }
    
    private let decoder = JSONDecoder()
    
    func getCoins(fromData data: Data) -> Result<[Coin], HTTPError> {
        do {
            let coins = try decoder.decode([Coin].self, from: data)
            return .success(coins)
        } catch let error as DecodingError {
            return .failure(.decodingError(error))
        } catch {
            return .failure(.networkError(error))
        }
    }
    
    func getPopularCoins(fromData data: Data) -> Result<PopularResponse, HTTPError> {
        do {
            let popular = try decoder.decode(PopularResponse.self, from: data)
            return .success(popular)
        } catch let error as DecodingError {
            return .failure(.decodingError(error))
        } catch {
            return .failure(.networkError(error))
        }
    }
    
    func getCoinById(fromData data: Data) -> Result<Coin, HTTPError> {
        do {
            let coinDetail = try decoder.decode(CoinDetail.self, from: data)
            let coin = coinDetail.toCoin()
            return .success(coin)
        } catch let error as DecodingError {
            return .failure(.decodingError(error))
        } catch {
            return .failure(.networkError(error))
        }
    }
    
    func getCoinsSearching(fromData data: Data) -> Result<[Coin], HTTPError> {
        do {
            let searchResponse = try decoder.decode(SearchResponse.self, from: data)
            let searchCoins = searchResponse.coins
            let coins = searchCoins.map { $0.toCoin() }
            return .success(coins)
        } catch let error as DecodingError {
            return .failure(.decodingError(error))
        } catch {
            return .failure(.networkError(error))
        }
    }
}
