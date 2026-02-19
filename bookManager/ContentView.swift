//
//  ContentView.swift
//  bookManager
//
//  Created by Alexander Dedman on 2/12/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var showAddSheet: Bool = false
    @State var books = getBooks()
    @State var newBook: Book = Book( title: "", author: "", cover: "", summary: "")
    
    var body: some View {
        NavigationStack{
            List($books, id:\.self.id){ $book in
                NavigationLink(destination: DetailView(book: $book)){
                    ListItemView(book: book)
                                    }//end NavigationLink

            }// end list
            .navigationTitle("Book Manager")
            .navigationBarItems(trailing: Button("Add", action: {
                showAddSheet.toggle()
            }))
            .sheet(isPresented: $showAddSheet){
                //onDismiss
                books.append(newBook)
                newBook = getNewBook()
            }content:{
                addEditView(book: $newBook)
            }
        } // end nav stack

    }
}

//#Preview {
//    ContentView()
//}
