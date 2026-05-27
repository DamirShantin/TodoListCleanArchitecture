//
//  DIContainer.swift
//  ToDoListCleanSwift
//
//  Created by Дамир Шаймуханбетов on 27.05.2026.
//

import Foundation
import CoreData


final class DIContainer{
    static let shared = DIContainer()
    
    private init() {}
    
    // MARK: - Note
    private lazy var noteRepo       = NoteRepositoryImpl(datasource: noteDataSource)
    private lazy var noteDataSource = NoteCoreDataManager(context: noteContext.persistentContainer.viewContext)
    private lazy var noteContext    = PersistentContainer()
    
    private lazy var noteCreateUseCase = CreateNoteUseCaseImpl(repo: noteRepo)
    private lazy var noteDeleteUseCase = DeleteNoteUseCaseImpl(repo: noteRepo)
    private lazy var noteFetchUseCase  = FetchNoteUseCaseImpl(repo: noteRepo)
    private lazy var noteUpdateUseCase = UpdateNoteUseCaseImpl(repo: noteRepo)

    
    func createMainScreenViewModal() -> MainScreenViewModal {
        return MainScreenViewModal(createUseCase: noteCreateUseCase, deleteUseCase: noteDeleteUseCase, fetchUseCase: noteFetchUseCase)
    }
    func createDetailNoteViewModel(note: Note) -> DetailNoteViewModel {
        return DetailNoteViewModel(note: note, updateUseCase: noteUpdateUseCase)
    }
}
