import Foundation
import Alamofire

class BookService {
    func fetchBook(query: String, completion: @escaping ([BookResponse]) -> Void) {
        let formattedQuery = query.replacingOccurrences(of: " ", with: "+")
        let url = "https://api.itbook.store/1.0/search/\(formattedQuery)"

        AF.request(url).responseDecodable(of: BookSearchResult.self) { response in
            switch response.result {
            case .success(let result):
                completion(result.books)
            case .failure:
                completion([])
            }
        }
    }
}

