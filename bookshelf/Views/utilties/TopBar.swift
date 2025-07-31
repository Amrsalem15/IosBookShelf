//
//  NavBar.swift
//  bookshelf
//
//  Created by amr salem helmy on 01/08/2025.
//


import Foundation
import SwiftUI

struct TopBar: View {
    
    var body: some View {
        
        VStack(spacing: -1) {
            
            HStack {
          Spacer()
                Text("Booky").foregroundColor(Color.white).font(.system(size: 23)).italic()
                Spacer()
                Button(action: {
                }) {
                    Image(systemName: "magnifyingglass")
                        .font(.system(size: 24))
                        .foregroundColor(Color.white).padding()
                }
            }.frame(maxWidth: .infinity)
                .background(Constants.primaryColor).background(ignoresSafeAreaEdges: .horizontal).frame(alignment: .top)
            
        }
        
        
    }
}
#Preview {
    TopBar()
}
