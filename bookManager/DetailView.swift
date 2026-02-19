//
//  detailView.swift
//  bookManager
//
//  Created by Alexander Dedman on 2/12/26.
//

import SwiftUI

struct DetailView: View {
    
    @Binding var book: Book
    @State private var showEditSheet: Bool = false
    
    var body: some View {
        VStack{
            HStack{
                //cover image
                Image(book.cover)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
                    .padding()
                //vstack
                VStack(alignment: .leading){
                    VStack{
                        Text(book.title)
                            .font(.headline)
                        Text("by \(book.author)")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }// end hstack vstack vstack
                }// end hstack vstack
                Text(book.summary)
            }// end hstack
            .padding(.horizontal)
        }
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarItems(trailing: Button("Edit", action: {
            showEditSheet.toggle()
        }))
        .sheet(isPresented: $showEditSheet) {
            addEditView(book: $book)
        }
    }
}

//#Preview {
//    DetailView(book: Book)
//}
