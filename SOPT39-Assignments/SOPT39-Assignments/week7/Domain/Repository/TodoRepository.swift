//
//  TodoRepository.swift
//  SOPT39-Assignments
//
//  Created by h2e on 12/11/26.
//

protocol TodoRepository {
    func fetchTodos() async throws -> [TodoEntity]
    func toggleTodo(id: Int) async throws -> TodoEntity
}
