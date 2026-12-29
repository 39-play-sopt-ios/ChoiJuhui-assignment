//
//  TodoMapper.swift
//  SOPT39-Assignments
//
//  Created by h2e on 12/11/26.
//

extension TodoDTO {
    func toEntity() -> TodoEntity {
        TodoEntity(id: todoId, title: content, isCompleted: done)
    }
}
