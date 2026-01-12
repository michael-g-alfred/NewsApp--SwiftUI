import SwiftUI

struct EmptyFallback: View {
    @Bindable var vm: NewsViewModel
    
    var body: some View {
        ContentUnavailableView {
            Label {
                Text("No Articles Found")
            } icon: {
                Image(systemName: "newspaper")
            }
        } description: {
            Text("Try adjusting your search or date filter")
        }
    }
}

#Preview {
    EmptyFallback(vm: NewsViewModel())
}
