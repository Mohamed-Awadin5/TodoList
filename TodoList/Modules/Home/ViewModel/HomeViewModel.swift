//
//  HomeViewModel.swift
//  ToDoList
//
//  Created by mohamed awadin7 on 15/10/2025.


import Foundation

class HomeViewModel {
    var localStorage: LocalStorageProtocol!
    init(localStorage: LocalStorageProtocol) {
        self.localStorage = localStorage
    }
    var bindAllTasks: (()->()) = {}
    var tasks: [Task] = [] {
        didSet {
            bindAllTasks()
        }
    }
    
    func getAllTasks() {
        tasks = localStorage.getAllTasks()
    }
    
    func deleteTask(withId: Int) {
        localStorage.deleteTask(withId: withId)
        self.getAllTasks()
    }
    
    func addNew(task: Task) {
        localStorage.saveTask(task)
        self.getAllTasks()
    }
    
    func updateTask(task: Task) {
        localStorage.updateTask(task)
        getAllTasks()
    }
}
