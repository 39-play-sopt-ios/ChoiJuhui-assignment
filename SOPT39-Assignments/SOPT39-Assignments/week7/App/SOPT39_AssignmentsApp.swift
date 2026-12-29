//
//  SOPT39_AssignmentsApp.swift
//  SOPT39-Assignments
//
//  Created by h2e on 10/11/26.
//

import SwiftUI

@main
struct SOPT39_AssignmentsApp: App {
    private let container = DIContainer()
    
    var body: some Scene {
        WindowGroup {
            TodoListView(viewModel: container.makeTodoListViewModel())
        }
    }
}
