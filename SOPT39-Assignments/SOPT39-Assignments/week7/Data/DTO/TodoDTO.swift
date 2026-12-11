//
//  TodoDTO.swift
//  SOPT39-Assignments
//
//  Created by h2e on 12/11/26.
//

struct TodoDTO: Decodable {
    let todoId: Int
    let content: String
    var done: Bool
}
