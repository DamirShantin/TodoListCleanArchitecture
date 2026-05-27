//
//  CoreDataManager.swift
//  ToDoListCleanSwift
//
//  Created by Дамир Шаймуханбетов on 27.05.2026.
//

import Foundation
import CoreData

final class NoteCoreDataManager: NoteDataSource {
    
    private let context: NSManagedObjectContext
    
    init(context: NSManagedObjectContext) {
        self.context = context
    }
    
    func createNote(note: Note) {
        let _ = NoteMapperCoreData.toEntity(note, context: context)
        try? context.save()
    }
    
    func fetchNotes() -> [Note] {
        let req = NoteDTO.fetchRequest()
        if let notes = try? context.fetch(req) {
            let domainNotes = notes.map { NoteMapperCoreData.toDomain($0)}
            return domainNotes
        } else {
            print(NoteError.inviledData.descriptional)
            return []
        }
    }
    
    func deleteNote(_ id: String) {
        let req = NoteDTO.fetchRequest()
        req.predicate = NSPredicate(format: "id = %@", id)
        if let notes = try? context.fetch(req), !notes.isEmpty, let result = notes.first {
            context.delete(result)
            try? context.save()
        } else {
            print(NoteError.notFoundNote.descriptional)
        }

    }
    
    func updateNote(note: Note) {
        let req = NoteDTO.fetchRequest()
        req.predicate = NSPredicate(format: "id = %@", note.id)
        if let notes = try? context.fetch(req), !notes.isEmpty, let result = notes.first {
            result.title = note.title
            result.date = note.date
            try? context.save()
        }
        
    }
}
