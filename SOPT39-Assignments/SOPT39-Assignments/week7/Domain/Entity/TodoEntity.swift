//
//  TodoEntity.swift
//  SOPT39-Assignments
//
//  Created by h2e on 12/11/26.
//

struct TodoEntity: Identifiable, Equatable {
    let id: Int
    let title: String
    var isCompleted: Bool
}
