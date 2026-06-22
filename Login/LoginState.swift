//
//  LoginState.swift
//  Login
//
//  Created by Neosoft on 19/06/26.
//

import SwiftUI
import Combine

@MainActor
public final class LoginState: ObservableObject {

    public static let shared = LoginState()

    @Published public var userName = ""

    private init() {}
}
