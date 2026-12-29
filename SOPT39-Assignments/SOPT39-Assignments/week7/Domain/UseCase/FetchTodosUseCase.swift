//
//  FetchTodosUseCase.swift
//  SOPT39-Assignments
//
//  Created by h2e on 12/11/26.
//

protocol FetchTodosUseCase {
    func execute() async throws -> [TodoEntity]
}

struct DefaultFetchTodosUseCase: FetchTodosUseCase {
    private let repository: TodoRepository
    
    init(repository: TodoRepository) {
        self.repository = repository
    }
    
    func execute() async throws -> [TodoEntity] {
        try await repository.fetchTodos()
    }
}
