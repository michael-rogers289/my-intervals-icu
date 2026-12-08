//
//  SettingsView.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/7/26.
//

import SwiftUI

struct SettingsView: View {

    private enum Constant {
        static let settingsUrlString = "https://intervals.icu/settings"
    }

    @State private var settingsViewModel = SettingsViewModel()

    var body: some View {
        NavigationStack {
            List {
                Section {
                    TextField(text: $settingsViewModel.apiKey) {
                        Text("Intervals.icu API Key")
                    }
                    .textContentType(.password)

                    TextField(text: $settingsViewModel.athleteId) {
                        Text("Intervals.icu Athlete ID")
                    }
                    .textContentType(.password)

                } header: {
                    Text("intervals.icu API Credentials")
                } footer: {
                    Text("Your Athlete ID and API key are in" +
                         " [Settings](\(Constant.settingsUrlString)) > Developer Settings"
                    )
                    .font(.caption2)
                }

            }
            .navigationTitle("Settings")
        }
    }
}
