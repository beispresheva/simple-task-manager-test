//
//  TaskFilter.swift
//  simple-task-manager-test
//
//  Created by Beis Presheva on 23.7.26.
//

enum TaskFilter: String, CaseIterable, Identifiable {
    case all = "All"
    case active = "Active"
    case completed = "Completed"

    var id: Self { self }
}
