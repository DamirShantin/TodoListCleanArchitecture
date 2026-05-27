//
//  MainScreenView.swift
//  ToDoListCleanSwift
//
//  Created by Дамир Шаймуханбетов on 27.05.2026.
//

import Foundation
import SwiftUI

struct MainView: View {
    
    @State private var path = NavigationPath()
    
    @StateObject var vm: MainScreenViewModal
    @State private var isPresentedNew: Bool = false
    @State private var textTitleNew: String = ""
    
    init() {
        _vm = StateObject(wrappedValue: DIContainer.shared.createMainScreenViewModal())
    }
    
    private func deleteNotes(at offsets: IndexSet) {
        offsets.forEach { index in
            let deleteNote = vm.notes[index]
            vm.delete(deleteNote.id)
        }
    }
    
    var body: some View {
        NavigationStack(path: $path) {
            VStack(alignment: .leading) {
                HStack{
                    Text("Заметки:")
                        .bold()
                        .font(.system(size: 30))
                    Spacer()
                    
                    Button {
                        isPresentedNew = true
                    } label: {
                        Image(systemName: "plus")
                            .resizable()
                            .frame(width: 15, height: 15)
                            .foregroundStyle(.black)
                            .background(.white)
                            .overlay(
                                Circle()
                                    .stroke(lineWidth: 1)
                                    .frame(width: 30, height: 30)
                            )
                    }
                }
                .padding()
                
                Spacer()
                List {
                    ForEach(vm.notes) { note in
                        NavigationLink(value: note) {
                            HStack {
                                Text(note.title)
                                    .foregroundStyle(.black)
                                    .font(.system(size: 20))
                                
                            }
                        }
                    }
                    .onDelete(perform: deleteNotes)
                }
                .onAppear(){
                    vm.fetch()
                }
                .sheet(isPresented: $isPresentedNew) {
                    VStack {
                        HStack{
                            Text("Новая заметка:")
                                .bold()
                                .font(.system(size: 30))
                                .padding()
                            Spacer()
                        }
                        
                        HStack(spacing: 5){
                            
                            Button {
                                textTitleNew = ""
                                isPresentedNew = false
                            } label: {
                                Text("Отмена")
                                    .foregroundStyle(.red)
                            }
                            Spacer()
                            Button {
                                vm.create(title: textTitleNew)
                                textTitleNew = ""
                                isPresentedNew = false
                            } label: {
                                Text("Сохранить")
                            }
                            .disabled(textTitleNew.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                        }
                        .padding(.horizontal)
                        
                        TextField("Название", text: $textTitleNew)
                            .padding(8)
                            .background(
                                RoundedRectangle(cornerRadius: 5)
                                    .stroke(lineWidth: 1)
                            )
                            .padding()

                        Spacer()
                    }
                    
                }
                
            }
            .navigationDestination(for: Note.self) { note in
                if let index = vm.notes.firstIndex(of: note) {
                    DetailView(vm: DIContainer.shared.createDetailNoteViewModel(note: vm.notes[index]))
                } else {
                    Text("Заметка не найдена")
                }
            }
        }
    }
}

#Preview {
    MainView()
}
