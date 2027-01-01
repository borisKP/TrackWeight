//
//  ContentView.swift
//  TrackWeight
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var loc: LocalizationManager
    @State private var showHomePage = true
    @State private var selectedTab = 1 // Start with Scale tab (index 1)

    var body: some View {
        if showHomePage {
            HomeView {
                showHomePage = false
            }
            .frame(minWidth: 700, minHeight: 620)
        } else {
            TabView(selection: $selectedTab) {
                TrackWeightView()
                    .tabItem {
                        Image(systemName: "arrow.3.trianglepath")
                        Text(loc.t("tab.guided"))
                    }
                    .tag(0)

                ScaleView()
                    .tabItem {
                        Image(systemName: "scalemass")
                        Text(loc.t("tab.scale"))
                    }
                    .tag(1)

                SettingsView()
                    .tabItem {
                        Image(systemName: "gearshape")
                        Text(loc.t("tab.settings"))
                    }
                    .tag(2)
            }
            .frame(minWidth: 700, minHeight: 620)
            .tint(TrackWeightTheme.cyan)
        }
    }
}
