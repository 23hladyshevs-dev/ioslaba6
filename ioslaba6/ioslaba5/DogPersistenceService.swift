import Foundation

class DogPersistenceService {
    private let fileManager = FileManager.default
    
    private var documentsURL: URL? {
        fileManager.urls(for: .documentDirectory, in: .userDomainMask).first
    }
    
    private var cacheURL: URL? {
        documentsURL?.appendingPathComponent("dogs_cache.json")
    }
    
    func saveBreeds(_ breeds: [DogBreed]) {
        guard let url = cacheURL else { return }
        do {
            let data = try JSONEncoder().encode(breeds)
            try data.write(to: url)
        } catch {
            print("Error saving to FileManager: \(error)")
        }
    }
    
    func loadBreeds() -> [DogBreed]? {
        guard let url = cacheURL else { return nil }
        do {
            let data = try Data(contentsOf: url)
            return try JSONDecoder().decode([DogBreed].self, from: data)
        } catch {
            return nil
        }
    }
}
