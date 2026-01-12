import SwiftUI

struct RemoteImage: View {
    let url: String?
    let height: CGFloat
    let contentMode: ContentMode
    let cornerRadius: CGFloat
    
    init(
        url: String?,
        height: CGFloat,
        contentMode: ContentMode = .fill,
        cornerRadius: CGFloat = 0
    ) {
        self.url = url
        self.height = height
        self.contentMode = contentMode
        self.cornerRadius = cornerRadius
    }
    
    var body: some View {
        GeometryReader { geometry in
            Group {
                if let urlString = url, let imageUrl = URL(string: urlString) {
                    AsyncImage(url: imageUrl) { phase in
                        switch phase {
                            case .empty:
                                placeholderView(showProgress: true)
                            case .success(let image):
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: contentMode)
                                    .frame(width: geometry.size.width, height: geometry.size.height)
                            case .failure:
                                placeholderView(showProgress: false)
                            @unknown default:
                                placeholderView(showProgress: false)
                        }
                    }
                } else {
                    placeholderView(showProgress: false)
                }
            }
            .frame(width: geometry.size.width, height: geometry.size.height)
            .clipped()
        }
        .frame(height: height)
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
    }
    
    @ViewBuilder
    private func placeholderView(showProgress: Bool) -> some View {
        ZStack {
            Color(.systemGray5)
            if showProgress {
                ProgressView()
            } else {
                Image(systemName: "photo")
                    .font(.system(size: 32))
                    .foregroundColor(.secondary)
            }
        }
    }
}
