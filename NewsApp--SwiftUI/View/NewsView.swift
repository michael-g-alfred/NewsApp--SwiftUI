import SwiftUI

struct NewsView: View {
    
    @State var vm = NewsViewModel()
    @State private var selectedArticle: Article? = nil
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                
                    // 1- Loading
                if vm.isLoading {
                    LoadingFallback()
                }
                
                    // 2- Error
                else if let error = vm.errorMessage {
                    ErrorFallback(message: error) {
                        Task {
                            await vm.fetchNews(
                                q: vm.searchQuery.isEmpty ? nil : vm.searchQuery,
                                sortBy: nil,
                                from: nil,
                                to: nil
                            )
                        }
                    }
                }
                
                    // 3- Content
                else {
                    
                        // Search Bar
                    if vm.isSearchActive {
                        SearchBarView(vm: vm)
                            .padding(.horizontal)
                            .background(Color(.systemBackground))
                            .transition(.move(edge: .bottom).combined(with: .opacity))
                    }
                    
                        // Empty State
                    if vm.news.isEmpty && vm.hasSearched {
                        EmptyFallback(vm: vm)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                    
                        // News List
                    else {
                        ScrollView {
                            LazyVStack(spacing: 16) {
                                ForEach(vm.news) { article in
                                    NewsCardView(article: article)
                                        .onTapGesture {
                                            selectedArticle = article
                                        }
                                }
                            }
                            .padding(.horizontal)
                            .padding(.top, 8)
                            .padding(.bottom, 20)
                        }
                    }
                }
            }
            .navigationTitle("News")
            .navigationBarTitleDisplayMode(.automatic)
            .toolbar {
                ToolbarItemGroup(placement: .topBarTrailing) {
                    toolBarView(vm: vm)
                }
            }
            .onAppear {
                if !vm.didLoadDefaultNews {
                    vm.didLoadDefaultNews = true
                    Task {
                        await vm.fetchNews(
                            q: nil,
                            sortBy: nil,
                            from: nil,
                            to: nil
                        )
                    }
                }
            }
            .sheet(item: $selectedArticle) { article in
                NewsDetailView(article: article)
            }
        }
    }
}
