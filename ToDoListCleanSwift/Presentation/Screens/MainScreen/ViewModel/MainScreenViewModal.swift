//
//  MainScreenViewModal.swift
//  ToDoListCleanSwift
//
//  Created by Дамир Шаймуханбетов on 27.05.2026.
//

import Foundation
import Combine

class MainScreenViewModal: ObservableObject {
    
    @Published var notes: [Note] = []
    
    private let createUseCase: CreateNoteUseCase
    private let deleteUseCase: DeleteNoteUseCase
    private let fetchUseCase:  FetchNoteUseCase
    
    init(createUseCase: CreateNoteUseCase, deleteUseCase: DeleteNoteUseCase, fetchUseCase: FetchNoteUseCase) {
        self.createUseCase = createUseCase
        self.deleteUseCase = deleteUseCase
        self.fetchUseCase  = fetchUseCase
    }
    
    func fetch() {
        notes = fetchUseCase.execute()
    }
    
    func create(title: String) {
        createUseCase.execute(note: Note(id: UUID().uuidString, title: title, date: Date()))
        fetch()
    }
    
    func delete(_ id: String){
        deleteUseCase.execute(id: id)
        fetch()
    }
    
}
