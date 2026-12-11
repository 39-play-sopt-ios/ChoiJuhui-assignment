//
//  TodoListViewModel.swift
//  SOPT39-Assignments
//
//  Created by h2e on 12/11/26.
//

import Observation

@Observable
final class TodoListViewModel {
    private(set) var todos: [TodoEntity] = []
    private(set) var isLoading = false
    var errorMessage: String?

    private let fetchTodosUseCase: FetchTodosUseCase
    private let toggleTodoUseCase: ToggleTodoUseCase

    init(fetchTodosUseCase: FetchTodosUseCase, toggleTodoUseCase: ToggleTodoUseCase) {
        self.fetchTodosUseCase = fetchTodosUseCase
        self.toggleTodoUseCase = toggleTodoUseCase
    }

    func fetchTodos() async {
        guard !isLoading else { return }
        isLoading = true
        defer { isLoading = false }

        do {
            todos = try await fetchTodosUseCase.execute()
        } catch {
            errorMessage = "투두를 불러오지 못했어요."
        }
    }

    func toggle(_ todo: TodoEntity) async {
        guard let index = todos.firstIndex(where: { $0.id == todo.id }) else { return }
        todos[index].isCompleted.toggle()

        do {
            let updated = try await toggleTodoUseCase.execute(id: todo.id)
            replace(updated)
        } catch {
            replace(todo)
            errorMessage = "상태를 바꾸지 못했어요."
        }
    }

    private func replace(_ todo: TodoEntity) {
        guard let index = todos.firstIndex(where: { $0.id == todo.id }) else { return }
        todos[index] = todo
    }
}
