//
//  API.swift
//  bookManager
//
//  Created by Alexander Dedman on 2/17/26.
//

import Foundation
func getBooks() -> [Book] {
    return [
        Book(title:"The Fellowship of the Ring",
             author:"J.R.R. Tolkien",
             cover:"lotr_fellowship",
             summary:"This is the first book in the LOTR Trilogy."),
        Book(title:"The Two Towers",
             author:"J.R.R. Tolkien",
             cover:"lotr_towers",
             summary:"This is the second book in the LOTR Trilogy."),
        Book(title:"The Return of the King",
             author:"J.R.R. Tolkien",
             cover:"lotr_return",
             summary:"This is the last book of the LOTR Trilogy."),
    ]
}

func getNewBook() -> Book {
    Book( title: "", author: "", cover: "", summary: "")
}
