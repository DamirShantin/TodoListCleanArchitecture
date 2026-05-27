//
//  Note.swift
//  ToDoListCleanSwift
//
//  Created by Дамир Шаймуханбетов on 27.05.2026.
//

import Foundation

struct Note: Identifiable, Hashable {
    let id:    String
    let title: String
    let date:  Date
}
