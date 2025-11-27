import Foundation
import Combine

class BookSearchViewModel: ObservableObject {
    @Published var books:[BookResponse] = []
    private let service = BookService()
    
    func loadBooks(query: String){
        service.fetchBook(query: query) {[weak self] books in
            DispatchQueue.main.async{
                self?.books = books
            }}
    }
}
 
