//
//  UpdateNoteUseCase.swift
//  ToDoListCleanSwift
//
//  Created by Дамир Шаймуханбетов on 27.05.2026.
//

import Foundation
protocol UpdateNoteUseCase {
    func execute(_ note: Note)
}

final class UpdateNoteUseCaseImpl: UpdateNoteUseCase {
    
    private let repo: NoteRepository
    
    init(repo: NoteRepository) {
        self.repo = repo
    }
    
    func execute(_ note: Note) {
        repo.updateNote(note)
    }
}
