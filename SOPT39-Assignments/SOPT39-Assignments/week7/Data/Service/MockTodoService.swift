//
//  MockTodoService.swift
//  SOPT39-Assignments
//
//  Created by h2e on 12/11/26.
//

enum MockTodoServiceError: Error {
    case notFound
}

final class MockTodoService: TodoService {
    private var todos: [TodoDTO] = [
        TodoDTO(todoId: 1, content: "합동세미나 회고 작성하기", done: false),
        TodoDTO(todoId: 2, content: "클린 아키텍처 과제 PR 올리기", done: false),
        TodoDTO(todoId: 3, content: "과제 코드리뷰 달기", done: true),
        TodoDTO(todoId: 4, content: "시스템SW 시험공부하기", done: false)
    ]

    func fetchTodos() async throws -> [TodoDTO] {
        try await Task.sleep(for: .milliseconds(500))
        return todos
    }

    func toggleTodo(id: Int) async throws -> TodoDTO {
        try await Task.sleep(for: .milliseconds(200))
        guard let index = todos.firstIndex(where: { $0.todoId == id }) else {
            throw MockTodoServiceError.notFound
        }
        todos[index].done.toggle()
        return todos[index]
    }
}
