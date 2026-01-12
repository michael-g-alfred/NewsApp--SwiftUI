import SwiftUI

    // MARK: - NewsDetailView (Fixed)
struct NewsDetailView: View {
    let article: Article
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                    // Image - without padding to go edge-to-edge
                if let imageUrl = article.urlToImage {
                    RemoteImage(url: imageUrl.absoluteString, height: 250)
                }
                
                    // Content with padding
                VStack(alignment: .leading, spacing: 16) {
                        // Source & Date
                    HStack {
                        Label(article.source.name, systemImage: "newspaper")
                            .font(.subheadline)
                            .foregroundColor(.blue)
                        
                        Spacer()
                        
                        if let publishedAt = article.publishedAt {
                            Text(formatDate(publishedAt))
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    }
                    
                        // Title
                    Text(article.title)
                        .font(.title2)
                        .fontWeight(.bold)
                    
                        // Author
                    if let author = article.author {
                        HStack {
                            Image(systemName: "person.circle")
                                .foregroundColor(.gray)
                            Text(author)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                    }
                    
                    Divider()
                    
                        // Description
                    if let description = article.description {
                        Text(description)
                            .font(.body)
                            .foregroundColor(.primary)
                    }
                    
                        // Content
                    if let content = article.content {
                        Text(content)
                            .font(.body)
                            .foregroundColor(.secondary)
                    }
                    
                        // Read More Button
                    Link(destination: article.url) {
                        HStack {
                            Text("Read full article")
                                .fontWeight(.semibold)
                            Image(systemName: "arrow.up.right")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }
                    .padding(.top, 20)
                }
                .padding(.horizontal)
                .padding(.bottom)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func formatDate(_ dateString: String) -> String {
        let formatter = ISO8601DateFormatter()
        guard let date = formatter.date(from: dateString) else {
            return dateString
        }
        
        let displayFormatter = DateFormatter()
        displayFormatter.dateFormat = "MMM d, yyyy • h:mm a"
        return displayFormatter.string(from: date)
    }
}
