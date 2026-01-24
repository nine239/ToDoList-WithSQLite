//
//  DatabaseManager.swift
//  ToDoListWithSQLite
//
//  Created by Nguyen Tuan Vinh on 23/1/26.
//

import Foundation
import SQLite3

final class DatabaseManager{
    static let shared = DatabaseManager()
    private var db : OpaquePointer?
    
    private init(){
        
    }
    
    private func openDatabase(){
        let fileManager = FileManager()
        let urls = fileManager.urls(for: .documentDirectory, in: .userDomainMask)
        let dbUrls = urls[0].appendingPathComponent("toDoList.sqlite", conformingTo: .database)
        
        if sqlite3_open(dbUrls.path, &db) == SQLITE_OK{
            print("open database successfully")
        }
        else{
            print("open database fail")
        }
    }
    
    
    private func createTodoTable(){
        let sql = """
            CREATE TABLE IF NOT EXISTS Todo(
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                title TEXT NOT NULL,
                isDone INTEGER NOT NULL DEFAULT 0
                dt datetime NOTNULL
            );
        """
        
        var statement : OpaquePointer?
        
        let result = sqlite3_prepare_v2(db, sql, -1, &statement, nil)
        
        guard result == SQLITE_OK else{
            print("prepare error : \(String(describing: sqlite3_errmsg(db)))")
            sqlite3_finalize(statement)
            return
        }
        
        let stepResult = sqlite3_step(statement)
        
        guard stepResult == SQLITE_DONE else{
            print("Execute create table failed : \(String(describing: sqlite3_errmsg(db)))")
            sqlite3_finalize(statement)
            return
        }
        
        print("Create table successfully")
        sqlite3_finalize(statement)
    }
}
