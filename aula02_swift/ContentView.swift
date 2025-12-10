//
//  ContentView.swift
//  aula02_swift
//
//  Created by user288793 on 12/8/25.
//

import SwiftUI

struct ContentView: View {

    @State private var username: String = ""
    @State private var password: String = ""
    @State private var alertMessage: String = ""
    @State private var showAlert: Bool = false
    @State private var showHomeScreen: Bool = false

    @available(*, deprecated)
    var body: some View {
        NavigationStack {
            VStack {
                TextField(
                    "Username", text: $username
                ).frame(maxWidth: 150)

                HStack {
                    SecureField(
                        "Password", text: $password
                    ).frame(maxWidth: 200)

                    Button(action: handleLogin) {
                        Image(systemName: "arrow.right.to.line.square.fill")
                    }
                }
                .frame(maxWidth: 150)
                .padding()

                .alert(alertMessage, isPresented: $showAlert) {
                    Button("Ok", role: .cancel) {}
                }
            }

            NavigationLink(destination: HomeView(), isActive: $showHomeScreen) {
                EmptyView()
            }.hidden()
        }
    }

    private func handleLogin() {
        if username == "Admin" && password == "123" {
            alertMessage = "Login feito com sucesso!"
        } else {
            alertMessage = "Credenciais invalidas!"
        }

        showHomeScreen = true
        showAlert = true
    }
}

#Preview {
    ContentView()
}

