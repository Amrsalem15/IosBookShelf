//
//  login&signupButtons.swift
//  bookshelf
//
//  Created by amr salem helmy on 01/08/2025.
//

import Foundation

import SwiftUI

import SwiftUI

struct PrimaryButton: View {
    var title: String = ""
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 25))
                .foregroundColor(.white)
                .padding()
                .frame(width: 207, height: 50)
                .background(Constants.primaryColor)
                .cornerRadius(10)
                .padding(.bottom,18)
        }
    }
}
struct SecondryButton: View {
    var title: String = ""
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 25))
                .foregroundColor(.white)
                .padding()
                .frame(width: 207, height: 50)
                .background(Constants.primaryColor)
                .cornerRadius(10)
                .padding(.bottom,18)
        }
    }
}
    
