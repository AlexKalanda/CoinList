
import UIKit

final class NetworkServices {
    static let shared = NetworkServices(); init () {}
    
    private let session = URLSession.shared
    let cache = NSCache<NSString,UIImage>()
    
    func getCoins(page: Int, completion: @escaping (Result<[Coin],HTTPError>) -> Void) {
        guard let url = NetworkManager.shared.createUrl(endpoint: .coinsMarket, page: page) else {
            completion(.failure(HTTPError.invalidURL))
            return
        }
        
        session.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(.networkError(error)))
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse else {
                completion(.failure(.badResponse))
                return
            }
            
            let statusCode = httpResponse.statusCode
            
            guard (200...299).contains(statusCode) else {
                completion(.failure(.invalidResponse(statusCode: statusCode)))
                return
            }
            
            guard let data = data else {
                completion(.failure(.noData))
                return
            }
            
            let result = ParsingService.shared.getCoins(fromData: data)
            completion(result)
            
        }.resume()
    }
    
    func getPopular(completion: @escaping (Result<PopularResponse, HTTPError>) -> Void) {
        guard let url = NetworkManager.shared.createUrlPopularCoins() else {
            completion(.failure(HTTPError.invalidURL))
            return
        }
        
        session.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(.networkError(error)))
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse else {
                completion(.failure(.badResponse))
                return
            }
            
            let statusCode = httpResponse.statusCode
            
            guard (200...299).contains(statusCode) else {
                completion(.failure(.invalidResponse(statusCode: statusCode)))
                return
            }
            
            guard let data = data else {
                completion(.failure(.noData))
                return
            }
            let result = ParsingService.shared.getPopularCoins(fromData: data)
            completion(result)
        }.resume()
    }
    
    func getCoinById(_ coinId: String, completion: @escaping (Result<Coin, HTTPError>) -> Void) {
        guard let url = NetworkManager.shared.createUrlForCoinById(coinId) else {
            completion(.failure(HTTPError.invalidURL))
            return
        }
                
        session.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(.networkError(error)))
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse else {
                completion(.failure(.badResponse))
                return
            }
            
            let statusCode = httpResponse.statusCode
            
            guard (200...299).contains(statusCode) else {
                print("Invalid response for \(coinId): \(statusCode)")
                completion(.failure(.invalidResponse(statusCode: statusCode)))
                return
            }
            
            guard let data = data else {
                completion(.failure(.noData))
                return
            }
    
            let result = ParsingService.shared.getCoinById(fromData: data)
            completion(result)
            
        }.resume()
    }
    
    func getSearch(text: String, completion: @escaping (Result<[Coin],HTTPError>) -> Void) {
        guard let url = NetworkManager.shared.createUrlSearchCoins(text: text) else {
            completion(.failure(.invalidURL))
            return
        }
        print(url.absoluteString)
        session.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(.networkError(error)))
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse else {
                completion(.failure(.badResponse))
                return
            }
            
            let statusCode = httpResponse.statusCode
            
            guard (200...299).contains(statusCode) else {
                print("Invalid response for: \(statusCode)")
                completion(.failure(.invalidResponse(statusCode: statusCode)))
                return
            }
            
            guard let data = data else {
                completion(.failure(.noData))
                return
            }
            
            let result = ParsingService.shared.getCoinsSearching(fromData: data)
            completion(result)
            
        }.resume()
    }
    
}
