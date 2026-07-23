//
//  TaskListView.swift
//  simple-task-manager-test
//
//  Created by Beis Presheva on 23.7.26.
//

import SwiftUI

struct TaskListView: View {
    
    @State private var taskListVM = TaskListViewModel()

    @State private var showingAddSheet = false
    @State private var newTaskTitle = ""

    
    // MARK: - Body
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                header
                filterPicker
                content
            }
            .padding(.horizontal)
            .navigationTitle("My Tasks")
            .safeAreaInset(edge: .bottom) {
                if !taskListVM.tasks.isEmpty {
                    Button(action: { showingAddSheet = true }) {
                        Label("Add Task", systemImage: "plus")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                    .padding(.horizontal)
                    .padding(.top, 8)
                    .padding(.bottom, 12)
                }
            }
        }
        .sheet(isPresented: $showingAddSheet) {
            AddTaskSheet(newTaskTitle: $newTaskTitle, onAdd: {
                taskListVM.addTask(newTaskTitle: newTaskTitle, showingAddSheet: showingAddSheet)
                newTaskTitle = ""
                showingAddSheet = false
            })
            .presentationDetents([.medium])
            
        }
    }

    
    // MARK: - Sections
    private var header: some View {
        HStack {
            Text("\(taskListVM.remainingCount) \(taskListVM.remainingCount == 1 ? "task" : "tasks") remaining")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Spacer()
        }
        .padding(.top, 4)
    }

    private var filterPicker: some View {
        Picker("Filter", selection: $taskListVM.filter) {
            ForEach(TaskFilter.allCases) { filter in
                Text(filter.rawValue).tag(filter)
            }
        }
        .pickerStyle(.segmented)
        .accessibilityLabel("Filter tasks")
    }

    @ViewBuilder
    private var content: some View {
        if taskListVM.tasks.isEmpty {
            ContentUnavailableView {
                Label("No tasks", systemImage: "checkmark.circle")
            } description: {
                Text("You're all caught up. Tap Add Task to create your first task.")
            } actions: {
                Button("Add Task") { showingAddSheet = true }
                    .buttonStyle(.borderedProminent)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        } else if taskListVM.filteredTasks.isEmpty {
            ContentUnavailableView {
                Label("No matching tasks", systemImage: "line.3.horizontal.decrease.circle")
            } description: {
                Text("Try a different filter or add a new task.")
            } actions: {
                Button("Add Task") { showingAddSheet = true }
                    .buttonStyle(.borderedProminent)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        } else {
            List {
                ForEach(taskListVM.filteredTasks) { task in
                    TaskRow(task: task) {
                        taskListVM.toggleTask(task)
                    }
                    .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                        Button(role: .destructive) {
                            taskListVM.deleteTask(task)
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    }
                }
            }
            .listStyle(.plain)
        }
    }
}

// MARK: - Subviews
struct TaskRow: View {
    let task: TaskItem
    let onToggle: () -> Void

    var body: some View {
        Button(action: onToggle) {
            HStack(spacing: 12) {
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(task.isCompleted ? .green : .secondary)
                    .imageScale(.large)
                Text(task.title)
                    .strikethrough(task.isCompleted, color: .secondary)
                    .foregroundStyle(task.isCompleted ? .secondary : .primary)
                Spacer()
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityLabel(task.title)
        .accessibilityHint(task.isCompleted ? "Completed" : "Active")
    }
}

#Preview {
    TaskListView()
}
