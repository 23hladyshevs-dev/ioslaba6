import SwiftUI
import Combine

struct DogListView: View {
    @StateObject var viewModel = DogBreedsViewModel()
    @StateObject var settings = SettingsManager()
    
    var body: some View {
        NavigationView {
            List(viewModel.breeds) { breed in
                HStack {
                    if let imageUrl = breed.image?.url, let url = URL(string: imageUrl) {
                        AsyncImage(url: url) { image in
                            image.resizable().aspectRatio(contentMode: .fill)
                        } placeholder: { ProgressView() }
                        .frame(width: 60, height: 60).cornerRadius(8)
                    }
                    
                    VStack(alignment: .leading) {
                        Text(breed.name)
                            .font(.system(size: settings.fontSize))
                            .fontWeight(.bold)
                            .foregroundColor(settings.isBlueTheme ? .blue : .primary)
                        
                        Text(breed.lifeSpan ?? "")
                            .font(.system(size: settings.fontSize - 4))
                    }
                }
            }
            .navigationTitle("The Dog API")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink(destination: SettingsView(settings: settings)) {
                        Image(systemName: "gear")
                    }
                }
            }
            .onAppear { viewModel.loadData() }
        }
    }
}
