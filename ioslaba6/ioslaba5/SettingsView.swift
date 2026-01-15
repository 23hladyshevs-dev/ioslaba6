import SwiftUI
import Combine

struct SettingsView: View {
    @ObservedObject var settings: SettingsManager
    
    var body: some View {
        Form {
            Section(header: Text("Інтерфейс")) {
                Toggle("Синя тема", isOn: $settings.isBlueTheme)
                
                VStack(alignment: .leading) {
                    Text("Розмір шрифту: \(Int(settings.fontSize))")
                    Slider(value: $settings.fontSize, in: 12...24, step: 1)
                }
            }
        }
        .navigationTitle("Налаштування")
    }
}
