//
//  NoteDataSource.swift
//  ToDoListCleanSwift
//
//  Created by Дамир Шаймуханбетов on 27.05.2026.
//

import Foundation
protocol NoteDataSource {
    func createNote(note: Note)
    func fetchNotes() -> [Note]
    func deleteNote(_ id: String)
    func updateNote(note: Note)
}
