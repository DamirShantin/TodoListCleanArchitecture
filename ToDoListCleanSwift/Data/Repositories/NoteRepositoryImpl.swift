//
//  NoteRepositoryImpl.swift
//  ToDoListCleanSwift
//
//  Created by Дамир Шаймуханбетов on 27.05.2026.
//

import Foundation

class NoteRepositoryImpl: NoteRepository {
    
    private let datasource: NoteDataSource
    
    init(datasource: NoteDataSource) {
        self.datasource = datasource
    }
    
    func createNote(note: Note) {
        datasource.createNote(note: note)
    }
    
    func updateNote(_ note: Note) {
        datasource.updateNote(note: note)
    }
    
    func deleteNote(id: String) {
        datasource.deleteNote(id)
    }
    
    func fetchNote() -> [Note] {
        return datasource.fetchNotes()
    }
    
}
