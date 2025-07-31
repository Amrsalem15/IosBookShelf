//
//  CategoriesGridView.swift
//  bookshelf
//
//  Created by amr salem helmy on 04/08/2025.
//


import Foundation
import SwiftUI

struct CategoriesGridView: View {
    var body: some View {
        Grid {
            ForEach(0..<Constants.categories.count-1 , id: \.self){
                index in
                if index % 2 == 0 {
                    GridRow {
                        NavigationLink(destination: CategoriesPage(selectedCategory: Constants.categories[index])) {
                            CategoriesCard(title:Constants.categories[index])
                        }
                        NavigationLink(destination: CategoriesPage(selectedCategory: Constants.categories[index+1])) {  CategoriesCard(title:Constants.categories[index+1])
                        }
                    }
                }
                
            }
            
        }
        .padding()
    }
}

#Preview {
    NavigationStack {
        CategoriesGridView()
    }
}
