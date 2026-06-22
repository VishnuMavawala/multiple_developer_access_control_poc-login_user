//
//  LoginView.swift
//  LoginView
//
//  Created by Neosoft on 19/06/26.
//

import Foundation
import SwiftUI
import Common

public struct LoginView: View {
    public var onSuccess: () -> Void
    @State public var email: String = ""
    @EnvironmentObject var appState: AppState
    
    public init(onSuccess: @escaping () -> Void) {
        self.onSuccess = onSuccess
    }
    
    public var body: some View {
        VStack(spacing: 20) {
            Text("Login")
                .font(.largeTitle)

            TextField("Email", text: $email)
                .textFieldStyle(.roundedBorder)

            SecureField("Password", text: .constant(""))
                .textFieldStyle(.roundedBorder)

            Button("Sign In") {
                print("Login tapped")
                LoginState.shared.userName = email
                appState.isLoggedIn = true
                onSuccess()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .background(AppColor.vishnuRed)
    }
}

#Preview {
    LoginView(onSuccess: {})
}
