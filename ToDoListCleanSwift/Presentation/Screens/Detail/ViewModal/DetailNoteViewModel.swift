//
//  DetailNoteViewModel.swift
//  ToDoListCleanSwift
//
//  Created by Дамир Шаймуханбетов on 27.05.2026.
//

import Foundation
import Combine

final class DetailNoteViewModel: ObservableObject{
    @Published var note: Note
    
    private let updateUseCase: UpdateNoteUseCase
    
    init(note: Note, updateUseCase: UpdateNoteUseCase) {
        self.note          = note
        self.updateUseCase = updateUseCase
    }
    
    func update(note: Note){
        updateUseCase.execute(note)
        self.note = note
    }
}
