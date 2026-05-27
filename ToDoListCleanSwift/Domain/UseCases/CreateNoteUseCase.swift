//
//  CreateNoteUseCase.swift
//  ToDoListCleanSwift
//
//  Created by Дамир Шаймуханбетов on 27.05.2026.
//

import Foundation
protocol CreateNoteUseCase {
    func execute(note: Note)
}

final class CreateNoteUseCaseImpl: CreateNoteUseCase {
    
    private let repo: NoteRepository
    
    init(repo: NoteRepository) {
        self.repo = repo
    }
    
    func execute(note: Note) {
        repo.createNote(note: note)
    }
}
