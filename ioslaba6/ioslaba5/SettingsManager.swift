import SwiftUI
import Combine

class SettingsManager: ObservableObject {
    @Published var fontSize: Double {
        didSet {
            UserDefaults.standard.set(fontSize, forKey: "app_font_size")
        }
    }
    
    @Published var isBlueTheme: Bool {
        didSet {
            UserDefaults.standard.set(isBlueTheme, forKey: "app_theme_blue")
        }
    }
    
    init() {
        self.fontSize = UserDefaults.standard.double(forKey: "app_font_size") == 0 ? 16 : UserDefaults.standard.double(forKey: "app_font_size")
        self.isBlueTheme = UserDefaults.standard.bool(forKey: "app_theme_blue")
    }
}
