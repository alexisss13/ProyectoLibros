import SwiftUI

struct BookSearchContentView: View {
    @StateObject private var viewModel = BookSearchViewModel()
    @State private var searchText = ""

    var body: some View {
        NavigationView {
            VStack {
                
                HStack {
                    TextField("Buscar libro...", text: $searchText)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(.horizontal)

                    Button("Buscar") {
                        viewModel.loadBooks(query: searchText)
                    }
                    .padding(.trailing)
                }
                .padding(.top)

                List(viewModel.books) { book in
                    HStack(alignment: .top) {
                        AsyncImage(url: URL(string: book.image)) { image in
                            image.resizable()
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 60, height: 90)
                        .cornerRadius(8)

                        VStack(alignment: .leading) {
                            Text(book.title)
                                .font(.headline)
                            Text(book.subtitle)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                            Text(book.price)
                                .font(.caption)
                                .foregroundColor(.green)
                        }
                    }
                }
                .navigationTitle("Buscar Libros")
            }
        }
    }
}

#Preview {
    BookSearchContentView()
}
