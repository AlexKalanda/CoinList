
import Foundation

final class NetworkManager {
    static let shared = NetworkManager(); private init() {}
    
    private let getaway = "https://"
    private let servises = "api.coingecko.com/api/v3"
    private let version = "x_cg_demo_api_key="
    private let apiKey = "CG-1MHKbsAe1tGBeTCVJ2rk1gRf"
    
    enum Endpoint {
        case coinsMarket
        case popularCoins
        case coinById(String)
        case search
        
        var endpoint: String {
            switch self {
            case .coinsMarket: return "/coins/markets"
            case .popularCoins: return "/search/trending"
            case .coinById(let id): return "/coins/\(id)"
            case .search: return "/search?"
            }
        }
    }
    
    
    func createUrl(endpoint: Endpoint, page: Int) -> URL? {
        guard let url = URL(string: getaway + servises + endpoint.endpoint) else {
            return nil
        }
        
        guard var components = URLComponents(url: url, resolvingAgainstBaseURL: true) else { return nil }
        
        let queryItems: [URLQueryItem] = [
            URLQueryItem(name: "vs_currency", value: "usd"),
            URLQueryItem(name: "per_page", value: "15"),
            URLQueryItem(name: "page", value: "\(page)"),
            URLQueryItem(name: "price_change_percentage", value: "24h"),
            URLQueryItem(name: "precision", value: "full"),
            URLQueryItem(name: "x_cg_demo_api_key", value: apiKey)
        ]
        
        components.queryItems = queryItems
        return components.url
    }
    
    func createUrlPopularCoins() -> URL? {
        guard let url = URL(string: getaway + servises + Endpoint.popularCoins.endpoint) else {
            return nil
        }
        
        guard var components = URLComponents(url: url, resolvingAgainstBaseURL: true) else { return nil }
        
        let queryItems: [URLQueryItem] = [
            URLQueryItem(name: "x_cg_demo_api_key", value: apiKey)
        ]
        components.queryItems = queryItems
        print(components.url!)
        return components.url
    }
    
    func createUrlForCoinById(_ coinId: String) -> URL? {
        guard let url = URL(string: getaway + servises + Endpoint.coinById(coinId).endpoint) else {
            return nil
        }
        print(url.absoluteString)
        guard var components = URLComponents(url: url, resolvingAgainstBaseURL: true) else { return nil }
        
        let queryItems: [URLQueryItem] = [
            URLQueryItem(name: "localization", value: "false"),
            URLQueryItem(name: "tickers", value: "false"),
            URLQueryItem(name: "market_data", value: "true"),
            URLQueryItem(name: "community_data", value: "false"),
            URLQueryItem(name: "developer_data", value: "false"),
            URLQueryItem(name: "sparkline", value: "false"),
            URLQueryItem(name: "x_cg_demo_api_key", value: apiKey)
        ]
        
        components.queryItems = queryItems
        return components.url
    }
    
    func createUrlSearchCoins(text: String) -> URL? {
        guard let url = URL(string: getaway + servises + Endpoint.search.endpoint) else {
            return nil
        }
        
        guard var components = URLComponents(url: url, resolvingAgainstBaseURL: true) else { return nil }
        
        let queryItems: [URLQueryItem] = [
            URLQueryItem(name: "x_cg_demo_api_key", value: apiKey),
            URLQueryItem(name: "query", value: text),
        ]
        
        components.queryItems = queryItems
        print(components.url!)
        return components.url
    }
    
}
