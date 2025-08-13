
import Foundation

enum HTTPError: Error {
    case invalidURL
    case invalidResponse(statusCode: Int)
    case badResponse
    case networkError(Error)
    case noData
    case decodingError(Error)
    
    var localizedDescription: String {
        switch self {
        case .invalidURL:
            return "Неверный URL адрес. Пожалуйста, проверьте параметры запроса."
        case .invalidResponse(statusCode: let code):
            return "Ошибка сервера: \(code)"
        case .badResponse:
            return "Некорректный ответ от сервера"
        case .networkError(let error):
            return "Network error: \(error.localizedDescription)"
        case .noData:
            return "Сервер не вернул данные"
        case .decodingError(let error):
            return "Ошибка обработки данных: \(error.localizedDescription)"
        }
    }
}
