import SwiftUI

struct toolBarView: View {
    @Bindable var vm: NewsViewModel
    
    var body: some View {
        HStack(spacing: 16) {
            Button {
                vm.isSearchActive.toggle()
            } label: {
                Image(systemName: vm.isSearchActive ? "magnifyingglass.circle.fill" : "magnifyingglass")
                    .foregroundColor(.accent)
            }
            
            Button {
                Task {
                    await vm.fetchNews(q: vm.searchQuery.isEmpty ? nil : vm.searchQuery,
                                       sortBy: nil, from: nil, to: nil)
                }
            } label: {
                Image(systemName: "arrow.clockwise")
                    .foregroundColor(.accent)
            }
        }
    }
}

#Preview {
    toolBarView(vm: NewsViewModel())
}
