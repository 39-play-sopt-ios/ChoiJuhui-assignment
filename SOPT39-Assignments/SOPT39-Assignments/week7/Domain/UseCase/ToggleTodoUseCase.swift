//
//  ToggleTodoUseCase.swift
//  SOPT39-Assignments
//
//  Created by h2e on 12/11/26.
//

protocol ToggleTodoUseCase {
    func execute(id: Int) async throws -> TodoEntity
}

struct DefaultToggleTodoUseCase: ToggleTodoUseCase {
    private let repository: TodoRepository
    
    init(repository: TodoRepository) {
        self.repository = repository
    }
    
    func execute(id: Int) async throws -> TodoEntity {
        try await repository.toggleTodo(id: id)
    }
}
