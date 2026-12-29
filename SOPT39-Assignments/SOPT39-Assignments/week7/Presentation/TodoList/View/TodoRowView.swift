//
//  TodoRowView.swift
//  SOPT39-Assignments
//
//  Created by h2e on 12/11/26.
//

import SwiftUI

struct TodoRowView: View {
    let todo: TodoEntity
    let onToggle: () -> Void

    var body: some View {
        Button(action: onToggle) {
            HStack(spacing: 12) {
                Image(systemName: todo.isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundStyle(todo.isCompleted ? Color.accentColor : Color.secondary)
                    .contentTransition(.symbolEffect(.replace))

                Text(todo.title)
                    .strikethrough(todo.isCompleted)
                    .foregroundStyle(todo.isCompleted ? .secondary : .primary)

                Spacer()
            }
            .padding(.vertical, 14)
            .padding(.horizontal, 16)
            .background(
                todo.isCompleted ? Color.gray50 : Color.clear,
                in: .rect(cornerRadius: 12)
            )
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .animation(.snappy, value: todo.isCompleted)
        .sensoryFeedback(.selection, trigger: todo.isCompleted)
        .accessibilityAddTraits(todo.isCompleted ? .isSelected : [])
    }
}
