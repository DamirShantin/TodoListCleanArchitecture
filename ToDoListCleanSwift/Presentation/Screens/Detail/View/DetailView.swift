//
//  DetailView.swift
//  ToDoListCleanSwift
//
//  Created by Дамир Шаймуханбетов on 27.05.2026.
//

import Foundation
import SwiftUI

struct DetailView: View {
    
    @StateObject var vm: DetailNoteViewModel
    @State private var isPresentedUpdate: Bool   = false
    @State private var textTitleUpdate:   String = ""
    
    var body: some View {
        VStack{
            HStack {
                Text("Ваша заметка")
                    .bold()
                    .font(.system(size: 30))
                Spacer()
                
            }
            HStack{
                Spacer()
                Button{
                    isPresentedUpdate = true
                } label: {
                    Text("Изменить")
                    
                }
            }
            HStack{
                Text(vm.note.title)
                Spacer()
            }
            
            Spacer()
        }
        .padding()
        .alert("Введите название",isPresented: $isPresentedUpdate) {
            TextField("Название", text: $textTitleUpdate)
            Button("Ок") {
                vm.update(note: Note(id: vm.note.id, title: textTitleUpdate, date: Date()))
                textTitleUpdate   = ""
                isPresentedUpdate = false
            }
        }
    }
}

