//
//  TaskItem.swift
//  simple-task-manager-test
//
//  Created by Beis Presheva on 23.7.26.
//

import Foundation

struct TaskItem: Identifiable {
    let id: UUID
    var title: String
    var isCompleted: Bool
    let createdAt: Date
    
    init(id: UUID = UUID(), title: String, isCompleted: Bool, createdAt: Date = Date()) {
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
        self.createdAt = createdAt
    }
}
