import SwiftUI
import UIKit

enum SpotifyTheme: String, CaseIterable, Identifiable {
    case original
    case ocean
    case dracula
    case nord
    case catppuccinMocha
    case rosePine
    case tokyoNight
    case gruvbox
    case blossom

    var id: String { rawValue }

    var name: String {
        switch self {
        case .original: return "Spotify (original)"
        case .ocean: return "Ocean"
        case .dracula: return "Dracula"
        case .nord: return "Nord"
        case .catppuccinMocha: return "Catppuccin Mocha"
        case .rosePine: return "Rosé Pine"
        case .tokyoNight: return "Tokyo Night"
        case .gruvbox: return "Gruvbox"
        case .blossom: return "Blossom"
        }
    }

    // Values are adapted from the matching color.ini schemes in spicetify-themes.
    var backgroundHex: String {
        switch self {
        case .original: return "121212"
        case .ocean: return "0F111A"
        case .dracula: return "44475A"
        case .nord: return "2E3440"
        case .catppuccinMocha: return "1E1E2E"
        case .rosePine: return "191724"
        case .tokyoNight: return "1A1B26"
        case .gruvbox: return "292828"
        case .blossom: return "1E2226"
        }
    }

    var surfaceHex: String {
        switch self {
        case .original: return "242424"
        case .ocean: return "00010A"
        case .dracula: return "6272A4"
        case .nord: return "2E3440"
        case .catppuccinMocha: return "313244"
        case .rosePine: return "2A2837"
        case .tokyoNight: return "16161E"
        case .gruvbox: return "3C3836"
        case .blossom: return "282E33"
        }
    }

    var accentHex: String {
        switch self {
        case .original: return "1ED760"
        case .ocean: return "FF4151"
        case .dracula: return "FFB86C"
        case .nord: return "81A1C1"
        case .catppuccinMocha: return "F38BA8"
        case .rosePine: return "31748F"
        case .tokyoNight: return "9ECE6A"
        case .gruvbox: return "FB4934"
        case .blossom: return "4D5C78"
        }
    }

    var textHex: String {
        switch self {
        case .original, .ocean, .dracula, .tokyoNight, .blossom: return "FFFFFF"
        case .nord: return "ECEFF4"
        case .catppuccinMocha: return "CDD6F4"
        case .rosePine: return "E0DEF4"
        case .gruvbox: return "FBF1C7"
        }
    }

    var secondaryTextHex: String {
        switch self {
        case .original: return "B3B3B3"
        case .ocean: return "F1F1F1"
        case .dracula: return "F8F8F2"
        case .nord: return "E5E9F0"
        case .catppuccinMocha: return "BAC2DE"
        case .rosePine: return "F0F0F0"
        case .tokyoNight: return "BB9AF7"
        case .gruvbox: return "D5C4A1"
        case .blossom: return "AAAAAA"
        }
    }

    var accent: UIColor { UIColor(Color(hex: accentHex)) }
    var background: UIColor { UIColor(Color(hex: backgroundHex)) }
    var text: UIColor { UIColor(Color(hex: textHex)) }

    func apply() {
        UIView.appearance().tintColor = accent
        UINavigationBar.appearance().tintColor = accent
        UIApplication.shared.windows.forEach { $0.tintColor = accent }
    }
}
