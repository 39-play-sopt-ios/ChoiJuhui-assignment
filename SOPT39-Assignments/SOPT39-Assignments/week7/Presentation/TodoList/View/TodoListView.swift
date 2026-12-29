//
//  TodoListView.swift
//  SOPT39-Assignments
//
//  Created by h2e on 12/11/26.
//

import SwiftUI

struct TodoListView: View {
    @State private var viewModel: TodoListViewModel

    init(viewModel: TodoListViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        NavigationStack {
            List(viewModel.todos) { todo in
                TodoRowView(todo: todo) {
                    Task { await viewModel.toggle(todo) }
                }
                .listRowSeparator(.hidden)
                .listRowInsets(EdgeInsets(top: 4, leading: 16, bottom: 4, trailing: 16))
            }
            .listStyle(.plain)
            .overlay {
                if viewModel.isLoading && viewModel.todos.isEmpty {
                    ProgressView()
                }
            }
            .navigationTitle("TODO")
            .task { await viewModel.fetchTodos() }
            .alert(
                "알림",
                isPresented: Binding(
                    get: { viewModel.errorMessage != nil },
                    set: { if !$0 { viewModel.errorMessage = nil } }
                )
            ) {
                Button("확인", role: .cancel) {}
            } message: {
                Text(viewModel.errorMessage ?? "")
            }
        }
    }
}
