import SwiftUI
import Foundation
import Combine

@MainActor
@Observable
class NewsViewModel {
    
    var isLoading: Bool = false
    var errorMessage: String? = nil
    var news: [Article] = []
    
        // search
    var isSearchActive: Bool = false
    var searchQuery: String = ""
    var hasSearched: Bool = false
    
        // date
    var isDatePickerActive: Bool = false
    var selectedDate: Date? = nil
    
    var didLoadDefaultNews = false
    
        // MARK: - Dynamic Date Calculation
    private func getDateString(daysAgo: Int = 0) -> String {
        let calendar = Calendar.current
        let date = calendar.date(byAdding: .day, value: -daysAgo, to: Date()) ?? Date()
        
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: date)
    }
    
    func fetchNews(q: String?, sortBy: String?, from: String?, to: String?) async {
        isLoading = true
        errorMessage = nil
        
            // Calculate dynamic dates
        let fromDate = from ?? getDateString(daysAgo: 2)  // 2 days ago
        let toDate = to ?? getDateString(daysAgo: 0)       // Today
        
        print("📅 Fetching news from: \(fromDate) to: \(toDate)")
        
            // Build URL components properly to handle special characters
        var components = URLComponents(string: "https://newsapi.org/v2/everything")
        
        components?.queryItems = [
            URLQueryItem(name: "q", value: q ?? "apple"),
            URLQueryItem(name: "from", value: fromDate),
            URLQueryItem(name: "to", value: toDate),
            URLQueryItem(name: "sortBy", value: sortBy ?? "publishedAt"),
            URLQueryItem(name: "apiKey", value: "1809d9eec4e54d53875c87c1db171f71")
        ]
        
        guard let url = components?.url else {
            errorMessage = "Invalid URL"
            isLoading = false
            return
        }
        
        print("🌐 Fetching URL: \(url.absoluteString)")
        
        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            
                // Check HTTP response
            if let httpResponse = response as? HTTPURLResponse {
                print("📡 Status Code: \(httpResponse.statusCode)")
                
                guard (200...299).contains(httpResponse.statusCode) else {
                        // Try to decode error response from NewsAPI
                    if let errorResponse = try? JSONDecoder().decode(NewsAPIError.self, from: data) {
                        errorMessage = errorResponse.message
                    } else {
                        errorMessage = "Server error: \(httpResponse.statusCode)"
                    }
                    isLoading = false
                    return
                }
            }
            
            let result = try JSONDecoder().decode(NewsModel.self, from: data)
            
                // Check if API returned an error status
            if result.status == "error" {
                errorMessage = "API Error: Please check your API key"
                isLoading = false
                return
            }
            
            hasSearched = true
            news = result.articles
            print("✅ Fetched \(result.articles.count) articles")
            
        } catch let decodingError as DecodingError {
            print("❌ Decoding Error: \(decodingError)")
            hasSearched = false
            
            switch decodingError {
                case .keyNotFound(let key, _):
                    errorMessage = "Missing key in response: \(key.stringValue)"
                case .typeMismatch(let type, _):
                    errorMessage = "Type mismatch for: \(type)"
                case .valueNotFound(let type, _):
                    errorMessage = "Missing value for type: \(type)"
                case .dataCorrupted(let context):
                    errorMessage = "Data corrupted: \(context.debugDescription)"
                @unknown default:
                    errorMessage = "Unknown decoding error"
            }
            
        } catch {
            print("❌ Network Error: \(error.localizedDescription)")
            hasSearched = false
            errorMessage = "Failed to fetch news: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
}

    // MARK: - Error Response Model
struct NewsAPIError: Codable {
    let status: String
    let code: String?
    let message: String
}
