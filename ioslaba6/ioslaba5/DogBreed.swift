import Foundation

struct DogBreed: Codable, Identifiable {
    let id: String
    let name: String
    let temperament: String?
    let lifeSpan: String?
    let image: DogImage?
    let breedGroup: String?

    enum CodingKeys: String, CodingKey {
        case id, name, temperament, image
        case lifeSpan = "life_span"
        case breedGroup = "breed_group"
    }
}

struct DogImage: Codable {
    let url: String?
}
