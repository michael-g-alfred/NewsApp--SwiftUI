import SwiftUI

    // MARK: - Card View
struct NewsCardView: View {
    let article: Article
    @State private var isImageLoaded = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
                // Image Section
            imageSection
            
                // Content Section
            VStack(alignment: .leading, spacing: 12) {
                    // Source and Date
                metadataSection
                
                    // Title
                Text(article.title)
                    .font(.headline)
                    .fontWeight(.bold)
                    .lineLimit(2)
                    .foregroundColor(.accent)
                
                    // Description
                if let description = article.description, !description.isEmpty {
                    Text(description)
                        .font(.subheadline)
                        .foregroundColor(.primary)
                        .lineLimit(2)
                }
                
                    // Author and Read More
                bottomSection
            }
            .padding()
        }
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: Color.black.opacity(0.08), radius: 6, x: 0, y: 1)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color(.systemGray4), lineWidth: 2)
        )
    }
    
        // MARK: - Image Section
    private var imageSection: some View {
        Group {
            if let imageUrl = article.urlToImage {
                AsyncImage(url: imageUrl) { phase in
                    switch phase {
                        case .empty:
                            placeholderView
                        case .success(let image):
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(height: 200)
                                .clipped()
                                .onAppear {
                                    withAnimation(.easeIn(duration: 0.3)) {
                                        isImageLoaded = true
                                    }
                                }
                        case .failure:
                            fallbackImageView
                        @unknown default:
                            placeholderView
                    }
                }
                .frame(height: 200)
            } else {
                fallbackImageView
            }
        }
    }
    
    private var placeholderView: some View {
        Rectangle()
            .fill(Color(.systemGray4))
            .frame(height: 200)
            .overlay(
                ProgressView()
            )
    }
    
    private var fallbackImageView: some View {
        Rectangle()
            .fill(Color(.systemGray4))
            .frame(height: 200)
            .overlay(
                Image(systemName: "photo")
                    .font(.system(size: 50))
                    .foregroundColor(Color(.systemGray2))
            )
    }
    
        // MARK: - Metadata Section
    private var metadataSection: some View {
        HStack(spacing: 8) {
                // Source Badge
            Text(article.source.name)
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(.white)
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(
                    Capsule()
                        .fill(.accent)
                )
            
            Spacer()
            
                // Date
            HStack(spacing: 4) {
                Image(systemName: "clock")
                    .font(.caption2)
                Text(article.publishedAt ?? "No Date")
                    .font(.caption)
                    .fontWeight(.medium)
            }
            .foregroundColor(.secondary)
        }
    }
    
        // MARK: - Bottom Section
    private var bottomSection: some View {
        HStack {
                // Author
            if let author = article.author, !author.isEmpty {
                HStack(spacing: 4) {
                    Image(systemName: "person.circle")
                        .font(.caption)
                        .foregroundColor(.accent)
                    Text(author)
                        .font(.caption)
                        .fontWeight(.bold)
                        .lineLimit(1)
                }
                .foregroundColor(.secondary)
            }
            
            Spacer()
            
                // Read More Button
            Link(destination: article.url) {
                HStack(spacing: 6) {
                    Text("Read More")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                    Image(systemName: "arrow.right.circle.fill")
                        .font(.subheadline)
                }
                .foregroundColor(.accentColor)
            }
            .buttonStyle(.plain)
        }
    }
}


#Preview(traits: .sizeThatFitsLayout) {
    NewsCardView(article: dummyNews[0])
}
