//
//  TaskListViewModel.swift
//  simple-task-manager-test
//
//  Created by Beis Presheva on 23.7.26.
//

import Foundation
import Observation

@Observable
class TaskListViewModel {
    var tasks: [TaskItem] = []
    var filter: TaskFilter = .all
    var remainingCount: Int { tasks.filter { !$0.isCompleted }.count }
    
    var filteredTasks: [TaskItem] {
        switch filter {
        case .all:
            return tasks
        case .active:
            return tasks.filter { !$0.isCompleted }
        case .completed:
            return tasks.filter { $0.isCompleted }
        }
    }
    
    func toggleTask(_ task: TaskItem) {
        if let idx = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[idx].isCompleted.toggle()
        }
    }

    func deleteTask(_ task: TaskItem) {
        tasks.removeAll { $0.id == task.id }
    }

    func addTask(newTaskTitle: String, showingAddSheet: Bool) {
        let title = newTaskTitle.trimmingCharacters(in: .whitespacesAndNewlines)
        
        if !title.isEmpty {
            tasks.insert(TaskItem(title: title, isCompleted: false), at: 0)
        }
    }
}
