import Foundation
import Combine

class DogAPIService {
    func fetchBreeds(completion: @escaping (Result<[DogBreed], Error>) -> Void) {
        guard let url = URL(string: "https://api.thedogapi.com/v1/breeds?limit=20") else { return }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("live_aoSyzVRLoOEpAXuEaqMsmAFTZKIA0hAKRnntfmXKfRLW6b8Nx0vHVFp8TfdNeGVf", forHTTPHeaderField: "x-api-key")
        
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                DispatchQueue.main.async { completion(.failure(error)) }
                return
            }
            
            guard let data = data else { return }
            
            do {
                let breeds = try JSONDecoder().decode([DogBreed].self, from: data)
                DispatchQueue.main.async {
                    completion(.success(breeds))
                }
            } catch let decodingError {
                print("Помилка декодування: \(decodingError)")
                DispatchQueue.main.async {
                    completion(.failure(decodingError))
                }
            }
        }
        task.resume()
    }
}
