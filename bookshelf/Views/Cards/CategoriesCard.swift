//
//  CategoriesCard.swift
//  bookshelf
//
//  Created by amr salem helmy on 01/08/2025.
//

import Foundation
import SwiftUI

struct CategoriesCard: View {
    var title: String = "Book Title"
    
    var body: some View {
        
        ZStack {
            LinearGradient(gradient: Gradient(colors: [.blue, .purple]),
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
            .frame(width: 180, height: 180)
            .cornerRadius(12)
            .shadow(radius: 5)
            
            Text(title.replacingOccurrences(of: "_", with: " "))
                .font(.system(size: 24))
                .bold()
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .minimumScaleFactor(0.6)
                .frame(width: 150)
                .padding()
        }
    
        
    }
}
#Preview {
    CategoriesCard(title: "Fantasy_smldsalksdmasld_slmxslx")
}
