import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            JobsView()
                .tabItem {
                    Label("Jobs", systemImage: "briefcase.fill")
                }
            
            JobsFavoriteView()
                .tabItem {
                    Label("Favoriten", systemImage: "star.fill")
                }
            
            SkillsView()
                .tabItem {
                    Label("Skills", systemImage: "brain.head.profile")
                }
            
            SettingsView()
                .tabItem {
                    Label("Einstellungen", systemImage: "gear")
                }
        }
    }
}

