import Foundation
import Combine

class DogBreedsViewModel: ObservableObject {
    @Published var breeds: [DogBreed] = []
    @Published var isLoading: Bool = false
    
    private let apiService = DogAPIService()
    private let persistence = DogPersistenceService()
    
    func loadData() {
        if let cached = persistence.loadBreeds() {
            self.breeds = cached
        }
        
        fetchFromAPI()
    }
    
    private func fetchFromAPI() {
        isLoading = true
        apiService.fetchBreeds { [weak self] result in
            self?.isLoading = false
            if case .success(let fetched) = result {
                self?.breeds = fetched
                self?.persistence.saveBreeds(fetched)
            }
        }
    }
}
