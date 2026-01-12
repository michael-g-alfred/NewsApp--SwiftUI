import Foundation

    // MARK: - Models
struct NewsModel: Codable {
    let status: String
    let totalResults: Int
    let articles: [Article]
}

struct Article: Codable, Hashable, Identifiable {
    var id: String { url.absoluteString }
    
    let source: Source
    let author: String?
    let title: String
    let description: String?
    let url: URL
    let urlToImage: URL?
    let publishedAt: String?
    let content: String?
}

struct Source: Codable, Hashable {
    let id: String?
    let name: String
}

    // MARK: - Dummy Data
let dummyNews: [Article] = [
    Article(
        source: Source(id: nil, name: "BBC News"),
        author: nil,
        title: "Netflix deal puts Gary Lineker in podcast super league - but can he succeed?",
        description: "In a big money move, Lineker will go head-to-head with his old employer with The Rest Is Football.",
        url: URL(string: "https://www.bbc.com/news/articles/c773vvmr5peo")!,
        urlToImage: URL(string: "https://ichef.bbci.co.uk/news/1024/branded_news/3cf7/live/e6a89fa0-d207-11f0-936b-f537e2f59ee5.jpg"),
        publishedAt: "2025-12-07T00:07:33Z",
        content: "While he was presenting Match of the Day and other football coverage for the BBC..."
    ),
    Article(
        source: Source(id: nil, name: "MacRumors"),
        author: "Hartley Charlton",
        title: "Apple Chip Chief Johny Srouji Could Be Next to Go as Exodus Continues",
        description: "Apple's senior vice president of hardware technologies Johny Srouji could be the next leading executive to leave the company amid an alarming exodus.",
        url: URL(string: "https://www.macrumors.com/2025/12/07/srouji-could-be-next-to-go-as-exodus-continues/")!,
        urlToImage: URL(string: "https://images.macrumors.com/t/T8C8sWem1HgJ9ILi8F_9cRZRTss=/1600x/article-new/2022/04/Johny-Srouji.jpg"),
        publishedAt: "2025-12-07T18:41:10Z",
        content: "Srouji recently told CEO Tim Cook that he might be leaving amid a wave of departures across the company."
    )
]




