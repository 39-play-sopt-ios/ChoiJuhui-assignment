//
//  DIContainer.swift
//  SOPT39-Assignments
//
//  Created by h2e on 12/11/26.
//

struct DIContainer {
    private let todoRepository: TodoRepository = DefaultTodoRepository(service: MockTodoService())
    
    func makeTodoListViewModel() -> TodoListViewModel {
        TodoListViewModel(
            fetchTodosUseCase: DefaultFetchTodosUseCase(repository: todoRepository),
            toggleTodoUseCase: DefaultToggleTodoUseCase(repository: todoRepository))
    }
}
