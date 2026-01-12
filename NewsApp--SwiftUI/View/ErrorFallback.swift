import SwiftUI

struct ErrorFallback: View {
    let message: String
    let retry: () -> Void
    
    var body: some View {
        ContentUnavailableView {
            Label {
                Text("Oops!")
            } icon: {
                Image(systemName: "exclamationmark.triangle")
            }
        } description: {
            Text(message)
        } actions: {
            Button(action: retry) {
                Label("Try Again", systemImage: "arrow.clockwise")
            }
            .buttonStyle(.borderedProminent)
            .glassEffect()
        }
    }
}

#Preview {
    ErrorFallback(message: "Something went wrong", retry: {})
}
