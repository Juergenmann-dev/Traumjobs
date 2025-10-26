    //
    //  TraumJobsApp.swift
    //  TraumJobs
    //

    import SwiftUI
    import SwiftData

    @main
    struct TraumJobsApp: App {
        // MARK: - Globale Einstellungen
        @AppStorage("username") private var username: String = ""
        @AppStorage("language") private var language = "Deutsch"
        @AppStorage("darkMode") private var darkMode = false
        @AppStorage("fontSize") private var fontSize = 16.0
        
        @State private var refreshID = UUID()   // sanfter Reload bei Sprachwechsel

        var body: some Scene {
            WindowGroup {
                Group {
                    if username.isEmpty {
                        WelcomeView()
                    } else {
                        MainTabView()
                    }
                }
                .id(refreshID)
                .modelContainer(for: [Job.self, Skill.self])
                
                // 🌍 Sprache — garantiert korrekt durch exakte Locale
                .environment(\.locale, currentLocale())
                
                // 🌗 Dark-/Light-Mode
                .preferredColorScheme(darkMode ? .dark : .light)
                
                // 🔠 Schriftgröße (Dynamic Type-Kategorie)
                .environment(\.sizeCategory, fontCategory(for: fontSize))
                
                // ✨ Animationen für sanftes Verhalten
                .animation(.easeInOut(duration: 0.25), value: fontSize)
                .onChange(of: language) { _ in
                    withAnimation(.easeInOut(duration: 0.3)) {
                        refreshID = UUID()
                    }
                }
            }
        }

        // MARK: - Lokalisierung sicherstellen
        private func currentLocale() -> Locale {
            switch language.lowercased() {
            case "deutsch", "german", "de":
                return Locale(identifier: "de")   // exakt "de" statt "de_DE"
            case "englisch", "english", "en":
                return Locale(identifier: "en")
            default:
                return Locale(identifier: "de")
            }
        }

        // MARK: - Schriftgrößen Mapping
        private func fontCategory(for size: Double) -> ContentSizeCategory {
            switch size {
            case ..<14: return .small
            case 14..<15: return .medium
            case 15..<16: return .large
            case 16..<17: return .extraLarge
            case 18..<19: return .extraExtraLarge
            default: return .extraExtraExtraLarge
            }
        }
    }

    // MARK: - Willkommen-View
    struct WelcomeView: View {
        @AppStorage("username") private var username = ""
        @State private var nameInput = ""
        
        var body: some View {
            VStack(spacing: 20) {
                Text("WelcomeTitle") // Lokalisierter Key
                    .font(.largeTitle.bold())
                Text("WelcomeSubtitle")
                    .font(.headline)
                TextField("NamePlaceholder", text: $nameInput)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)
                Button("ContinueButton") {
                    username = nameInput.trimmingCharacters(in: .whitespaces)
                }
                .buttonStyle(.borderedProminent)
                .disabled(nameInput.isEmpty)
            }
            .padding()
        }
    }
