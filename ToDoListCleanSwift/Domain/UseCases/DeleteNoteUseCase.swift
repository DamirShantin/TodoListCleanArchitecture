//
//  DeleteNoteUseCase.swift
//  ToDoListCleanSwift
//
//  Created by Дамир Шаймуханбетов on 27.05.2026.
//

import Foundation
protocol DeleteNoteUseCase {
    func execute(id: String)
}

final class DeleteNoteUseCaseImpl: DeleteNoteUseCase {
    
    private let repo: NoteRepository
    
    init(repo: NoteRepository) {
        self.repo = repo
    }
    
    func execute(id: String) {
        repo.deleteNote(id: id)
    }
}
