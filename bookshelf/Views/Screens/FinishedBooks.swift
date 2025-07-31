//
//  FinishedBooks 2.swift
//  bookshelf
//
//  Created by amr salem helmy on 01/08/2025.
//


import Foundation
import SwiftUI
import SwiftData
public struct FinishedBooks: View {
    @Query var finishedBooks: [LocalFinishedBooks]
    
    public var body: some View {
        
            ZStack {
                Image("Login 2").resizable()
                VStack{
                    ScrollView(.vertical, showsIndicators: false) {
                        if finishedBooks.count != 0 {
                            let columns = [
                                GridItem(.flexible()),
                                GridItem(.flexible())
                            ]
                            
                            LazyVGrid(columns: columns, spacing: 16) {
                                ForEach(finishedBooks, id: \.id) { theFinishedBook in
                                    
                                    
                                    NavigationLink(destination: BookView(book: Book(finishedBook: theFinishedBook))) {
                                        BookCard(
                                           book: Book(finishedBook:theFinishedBook)
                                            ,hasDeleteButton: true, isFinished: true
                                        )
                                    }
                                    
                                    
                                }
                            }
                            
                        }else{
                            Text("No Finished Books")
                                .font(.system(size: 25))
                            
                        }
                        
                    }
                }.padding(.top)
            }.toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Finished Books").font(.system(size:30)).padding(.vertical)
                    
                }
            }.navigationBarTitleDisplayMode(.inline)
                .toolbarBackground(Color.gray.opacity(0.05), for: .navigationBar)
                .toolbarBackground(.visible, for: .navigationBar)

        
    }
}

#Preview {
    NavigationStack {
        FinishedBooks()
    }
}
