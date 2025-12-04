//
//  LocalStorageProtocol.swift
//  ToDoList
//
//  Created by mohamed awadin7 on 15/10/2025.


import Foundation

protocol LocalStorageProtocol {
    func getAllTasks() -> [Task]
    func saveTask(_ task: Task)
    func deleteTask(withId id: Int)
    func updateTask(_ task: Task)
}
