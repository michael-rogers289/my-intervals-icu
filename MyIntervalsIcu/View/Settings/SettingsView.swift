//
//  SettingsView.swift
//  MyIntervalsIcu
//
//  Created by Mike Rogers on 12/7/26.
//

import SwiftUI

struct SettingsView: View {

    @State private var settingsViewModel = SettingsViewModel()

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ToggleSecureTextField(text: $settingsViewModel.apiKey) {
                        Text("Intervals.icu API Key")
                    }
                    .privacySensitive()

                    ToggleSecureTextField(text: $settingsViewModel.athleteId) {
                        Text("Intervals.icu Athlete ID")
                    }
                    .privacySensitive()

                } header: {
                    Text("intervals.icu API Credentials")
                } footer: {
                    Text(settingsViewModel.settingsLink)
                    .font(.caption2)
                }

                Section {
                    Button(role: .confirm) {
                        settingsViewModel.testAndSaveApiCredentials()
                    } label: {
                        HStack {
                            Text("Test and Update Credentials")
                            Spacer()
                            if settingsViewModel.isLoading {
                                ProgressView()
                            } else if settingsViewModel.lastTestWasSuccessful == true {
                                Image(systemName: "checkmark.circle.fill")
                                    .tint(.green)
                            } else if settingsViewModel.lastTestWasSuccessful == false {
                                Image(systemName: "xmark.circle.fill")
                                    .tint(.red)
                            }
                        }
                    }
                    .tint(.primary)
                    .disabled(settingsViewModel.isLoading)

                    if settingsViewModel.isLoggedIn {
                        Button(role: .destructive) {
                            settingsViewModel.logout()
                        } label: {
                            Text("Logout")
                        }
                    }
                }

                Section {
                    Toggle(isOn: $settingsViewModel.usesMetricActivityMeasurement) {
                        Text("Metric Measurements")
                    }
                }

                Section {
                    Button("Clear Cache", role: .destructive) {
                        settingsViewModel.clearCache()
                    }
                } footer: {
                    let databaseSize = Text(
                        settingsViewModel.databaseSize,
                        format: .measurement(
                            width: .abbreviated,
                            numberFormatStyle: .number.precision(.fractionLength(1))
                        )
                    )
                    Text("Current Cache Size: \(databaseSize)")
                }

            }
            .navigationTitle("Settings")
            .onAppear { settingsViewModel.onAppear() }
            .onDisappear { settingsViewModel.onDisappear() }
        }
    }
}

struct ToggleSecureTextField<Label: View>: View {

    private enum FocusField {
        case secure, unsecure
    }

    @Binding var text: String
    let label: () -> Label

    @FocusState private var focus: FocusField?
    @State private var isSecure = true

    var body: some View {
        HStack {
            Group {
                if isSecure {
                    SecureField(text: $text, label: label)
                        .focused($focus, equals: .secure)
                } else {
                    TextField(text: $text, label: label)
                        .focused($focus, equals: .unsecure)
                }
            }

            Button {
                isSecure.toggle()
            } label: {
                if isSecure {
                    Image(systemName: "eye.fill")
                } else {
                    Image(systemName: "eye.slash.fill")
                }
            }
            .tint(.primary)

        }
        .onChange(of: isSecure) {
            guard focus != nil else { return }
            focus = if isSecure {
                .secure
            } else {
                .unsecure
            }
        }
    }

}
