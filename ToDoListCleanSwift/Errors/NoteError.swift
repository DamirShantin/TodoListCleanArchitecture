//
//  NoteError.swift
//  ToDoListCleanSwift
//
//  Created by Дамир Шаймуханбетов on 27.05.2026.
//

import Foundation

enum NoteError: Error {
    case inviledData, notFoundNote
    
    var descriptional: String {
        switch self {
        case .inviledData: "Не найдены данные"
        case .notFoundNote: "Не найдена заметка"
        }
    }
}
