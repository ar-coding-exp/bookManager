//
//  Book.swift
//  bookManager
//
//  Created by Alexander Dedman on 2/12/26.
//


import Foundation

struct Book: Identifiable, Hashable {
    let id: UUID = UUID()
    var title: String
    var author: String
    var cover: String
    var summary: String
}
