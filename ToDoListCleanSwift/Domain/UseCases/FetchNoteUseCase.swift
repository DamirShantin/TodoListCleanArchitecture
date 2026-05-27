//
//  FetchNoteUseCase.swift
//  ToDoListCleanSwift
//
//  Created by Дамир Шаймуханбетов on 27.05.2026.
//

import Foundation
protocol FetchNoteUseCase {
    func execute()  -> [Note]
}

final class FetchNoteUseCaseImpl: FetchNoteUseCase {
    
    private let repo: NoteRepository
    
    init(repo: NoteRepository) {
        self.repo = repo
    }
    
    func execute() -> [Note] {
        let notes = repo.fetchNote()
        return notes
    }
    
    
}
