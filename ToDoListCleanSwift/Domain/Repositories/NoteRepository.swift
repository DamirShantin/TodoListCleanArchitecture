//
//  NoteRepository.swift
//  ToDoListCleanSwift
//
//  Created by Дамир Шаймуханбетов on 27.05.2026.
//

import Foundation

protocol NoteRepository {
    func createNote(note: Note)
    func updateNote(_ note: Note)
    func deleteNote(id: String)
    func fetchNote() ->  [Note]
}
