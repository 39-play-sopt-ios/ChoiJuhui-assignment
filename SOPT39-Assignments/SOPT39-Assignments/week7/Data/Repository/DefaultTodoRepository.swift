//
//  DefaultTodoRepository.swift
//  SOPT39-Assignments
//
//  Created by h2e on 12/11/26.
//

struct DefaultTodoRepository: TodoRepository {
    private let service: TodoService
    
    init(service: TodoService) {
        self.service = service
    }
    
    func fetchTodos() async throws -> [TodoEntity] {
        try await service.fetchTodos().map { $0.toEntity() }
    }
    
    func toggleTodo(id: Int) async throws -> TodoEntity {
        try await service.toggleTodo(id: id).toEntity()
    }
}
