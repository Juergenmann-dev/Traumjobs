    //
    //  SettingsView.swift
    //  TraumJobs
    //

    import SwiftUI

    struct SettingsView: View {
        // MARK: - AppStorage Variablen
        @AppStorage("username") private var username = ""
        @AppStorage("email") private var email = ""
        @AppStorage("birthdate") private var birthdate = Date()
        @AppStorage("city") private var city = ""
        @AppStorage("notifications") private var notifications = true
        @AppStorage("language") private var language = "Deutsch"
        @AppStorage("darkMode") private var darkMode = false
        @AppStorage("fontSize") private var fontSize = 16.0

        // MARK: - View
        var body: some View {
            NavigationStack {
                Form {
                    // MARK: - Benutzerbereich
                    Section("UserSection") {
                        TextField("NamePlaceholder", text: $username)
                            .textInputAutocapitalization(.words)
                        TextField("EmailPlaceholder", text: $email)
                            .keyboardType(.emailAddress)
                        DatePicker("BirthdateLabel", selection: $birthdate, displayedComponents: .date)
                        TextField("CityPlaceholder", text: $city)
                            .textInputAutocapitalization(.words)
                    }

                    // MARK: - App-Einstellungen
                    Section("SettingsSection") {
                        Toggle("NotificationsLabel", isOn: $notifications)

                        Picker("LanguageLabel", selection: $language) {
                            Text("Deutsch").tag("Deutsch")
                            Text("Englisch").tag("Englisch")
                        }
                        .pickerStyle(.menu)

                        Toggle("DarkModeLabel", isOn: $darkMode)

                        HStack {
                            Text("FontSizeLabel \(Int(fontSize)) pt")
                            Spacer()
                            Stepper("", value: $fontSize, in: 12...24, step: 1)
                                .labelsHidden()
                        }
                    }
                }
                .navigationTitle(Text("SettingsTitle"))
                .animation(.easeInOut(duration: 0.3), value: fontSize)
            }
        }
    }
