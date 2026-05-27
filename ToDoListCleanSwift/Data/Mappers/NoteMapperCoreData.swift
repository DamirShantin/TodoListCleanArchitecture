//
//  NoteMapperCoreData.swift
//  ToDoListCleanSwift
//
//  Created by Дамир Шаймуханбетов on 27.05.2026.
//

import Foundation
import CoreData

struct NoteMapperCoreData {
    static func toDomain(_ entity: NoteDTO) -> Note {
        let noteTitle = entity.title
        return Note(id: entity.id, title: noteTitle, date: entity.date)
    }
    
    static func toEntity(_ note: Note, context: NSManagedObjectContext) -> NoteDTO {
        let noteDTO = NoteDTO(context: context)
        noteDTO.id    = note.id
        noteDTO.title = note.title
        noteDTO.date  = note.date
        return noteDTO
    }
}
