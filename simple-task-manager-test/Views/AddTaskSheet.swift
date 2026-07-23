//
//  AddTaskSheet.swift
//  simple-task-manager-test
//
//  Created by Beis Presheva on 23.7.26.
//

import SwiftUI

struct AddTaskSheet: View {
    @Binding var newTaskTitle: String
    var onAdd: () -> Void
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                Section("Task") {
                    TextField("Enter task title", text: $newTaskTitle)
                        .submitLabel(.done)
                        .onSubmit(onAdd)
                }
            }
            .navigationTitle("New Task")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") { onAdd() }
                        .disabled(newTaskTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }
}

#Preview {
    let vm = TaskListViewModel()
    
    AddTaskSheet(newTaskTitle: .constant("Text"), onAdd: { vm.addTask(newTaskTitle: "Text", showingAddSheet: true)
    })
}
