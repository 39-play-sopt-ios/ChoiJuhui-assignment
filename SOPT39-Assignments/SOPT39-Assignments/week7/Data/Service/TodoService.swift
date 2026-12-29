//
//  TodoService.swift
//  SOPT39-Assignments
//
//  Created by h2e on 12/11/26.
//

protocol TodoService {
    func fetchTodos() async throws -> [TodoDTO]
    func toggleTodo(id: Int) async throws -> TodoDTO
}
