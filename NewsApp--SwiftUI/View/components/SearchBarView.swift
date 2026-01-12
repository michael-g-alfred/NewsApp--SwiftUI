import SwiftUI

struct SearchBarView: View {
    @Bindable var vm: NewsViewModel
    
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.gray)
                
                TextField("Search news...", text: $vm.searchQuery)
                    .textFieldStyle(.plain)
                    .submitLabel(.search)
                    .onSubmit {
                        submitSearch()
                    }
                
                if !vm.searchQuery.isEmpty {
                    Button {
                        vm.searchQuery = ""
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.gray)
                    }
                }
            }
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(12)
            .shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: 4)
            
            Button {
                submitSearch()
            } label: {
                Text("Search")
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(12)
            }
            .padding(.vertical, 16)
            
            Divider()
        }
    }
    
    private func submitSearch() {
        Task {
            await vm.fetchNews(
                q: vm.searchQuery.isEmpty ? nil : vm.searchQuery,
                sortBy: nil,
                from: nil,
                to: nil
            )
            vm.isSearchActive = false
        }
    }
}

#Preview {
    SearchBarView(vm: NewsViewModel())
        .padding()
}
