//
//  NoteDTO+CoreDataClass.swift
//  ToDoListCleanSwift
//
//  Created by Дамир Шаймуханбетов on 27.05.2026.
//
//

public import Foundation
public import CoreData

public typealias NoteDTOCoreDataClassSet = NSSet

@objc(NoteDTO)
public class NoteDTO: NSManagedObject {

}

public typealias NoteDTOCoreDataPropertiesSet = NSSet

extension NoteDTO {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<NoteDTO> {
        return NSFetchRequest<NoteDTO>(entityName: "NoteDTO")
    }

    @NSManaged public var date: Date
    @NSManaged public var id: String
    @NSManaged public var title: String

}

extension NoteDTO : Identifiable {

}
