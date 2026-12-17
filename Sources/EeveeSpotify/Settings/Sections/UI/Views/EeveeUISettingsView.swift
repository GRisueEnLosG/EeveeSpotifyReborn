import SwiftUI
import UIKit

struct EeveeUISettingsView: View {
    @State var lyricsColors = UserDefaults.lyricsColors
    @State private var spotifyTheme = UserDefaults.spotifyTheme

    var body: some View {
        List {
            Section(
                header: Text("spotify_theme_section".localized),
                footer: Text("spotify_theme_description".localized)
            ) {
                Picker("spotify_theme_picker".localized, selection: $spotifyTheme) {
                    ForEach(SpotifyTheme.allCases) { theme in
                        Text(theme.name).tag(theme)
                    }
                }

                HStack(spacing: 12) {
                    themeSwatch("spotify_theme_background".localized, color: spotifyTheme.backgroundHex)
                    themeSwatch("spotify_theme_surface".localized, color: spotifyTheme.surfaceHex)
                    themeSwatch("spotify_theme_accent".localized, color: spotifyTheme.accentHex)
                    themeSwatch("spotify_theme_text".localized, color: spotifyTheme.textHex)
                }
                .padding(.vertical, 4)
            }
            .onChange(of: spotifyTheme) { theme in
                UserDefaults.spotifyTheme = theme
                theme.apply()
            }

            if UserDefaults.lyricsSource.isReplacingLyrics {
                Section(
                    header: Text("lyrics_background_color_section".localized),
                    footer: Text("lyrics_background_color_section_description".localized)
                ) {
                    Toggle(
                        "display_original_colors".localized,
                        isOn: $lyricsColors.displayOriginalColors
                    )
                    
                    Toggle(
                        "use_static_color".localized,
                        isOn: $lyricsColors.useStaticColor
                    )
                    
                    if lyricsColors.useStaticColor {
                        ColorPicker(
                            "static_color".localized,
                            selection: Binding<Color>(
                                get: { Color(hex: lyricsColors.staticColor) },
                                set: { lyricsColors.staticColor = $0.hexString }
                            ),
                            supportsOpacity: false
                        )
                    }
                    else {
                        VStack(alignment: .leading, spacing: 5) {
                            Text("color_normalization_factor".localized)
                            
                            Slider(
                                value: $lyricsColors.normalizationFactor,
                                in: 0.2...0.8,
                                step: 0.1
                            )
                        }
                    }
                }
                .onChange(of: lyricsColors) { lyricsColors in
                    UserDefaults.lyricsColors = lyricsColors
                }
            }
            
            Section {
                Toggle(
                    "dark_popups".localized,
                    isOn: Binding<Bool>(
                        get: { UserDefaults.darkPopUps },
                        set: { UserDefaults.darkPopUps = $0 }
                    )
                )
            }
            
            NonIPadSpacerView()
        }
        
        .listStyle(GroupedListStyle())
        .animation(.default, value: lyricsColors)
    }

    private func themeSwatch(_ title: String, color: String) -> some View {
        VStack(spacing: 4) {
            Circle()
                .fill(Color(hex: color))
                .frame(width: 24, height: 24)
                .overlay(Circle().stroke(Color.gray.opacity(0.35), lineWidth: 1))
            Text(title)
                .font(.caption2)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
}
