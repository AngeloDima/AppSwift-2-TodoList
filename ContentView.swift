//
//  ContentView.swift
//  TodoList
//
//  Created by Angelo Di Mauro on 25/12/25.
//

import SwiftUI
import SwiftData

struct Todo: Identifiable {
    let id = UUID()
    let text: String
}

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]
    
    @State
    var dataTodoList: [Todo] = [
        Todo(text: "Dedica del tempo a sistemare la scrivania, eliminare oggetti inutili, organizzare documenti fisici e digitali, pulire le superfici e rendere lo spazio più funzionale e ordinato."),
        
        Todo(text: "Analizza impegni, scadenze e obiettivi personali o lavorativi, definisci le priorità, suddividi le attività in task più piccoli e assegna tempi realistici per migliorare produttività e concentrazione."),
        
        Todo(text: "Dedica del tempo a sistemare la scrivania, eliminare oggetti inutili, organizzare documenti fisici e digitali, pulire le superfici e rendere lo spazio più funzionale e ordinato.")
    ]

    
    
    
    @State
    var isNewTask: Bool = false
    
    @State
    var valueTask: String = ""
    
    var body: some View {
        VStack(spacing: 0) {

            // HEADER (senza padding generale)
            HStack {
                headerApp
                Spacer()
            }
            .padding(10)
            .background(Color.blue.opacity(0.7))

            // CONTENUTO (con padding generale)
            VStack {
                contentTodoList
                Spacer()
                NewTask
            }
            .padding() // 👈 padding generale SOLO qui
        }
        .sheet(isPresented: $isNewTask) {
            formNewTask.presentationDetents([.medium])
        }
    }

    
    
    var formNewTask: some View {
        Form {
            Section(header: Text("New Task")) {
                TextField("New Task", text: $valueTask)
                
                Button("Add Task"){
                    dataTodoList.append(
                        Todo(text: valueTask)
                    )
                    isNewTask.toggle()
                    valueTask = ""
                }
            }
        }
    }
    
    
    
    
    
    
    
    
    
    
    
    
    var NewTask: some View {

            Button {
                isNewTask.toggle()
            } label: {
                Text("New Task")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .foregroundStyle(.white)
                    .background(Color.green.opacity(0.7))
                    .cornerRadius(12)
            }

    }

    
    
    
    var contentTodoList: some View {
        VStack(spacing: 14) {
            ForEach(dataTodoList) { item in
                HStack(spacing: 12) {

                    Text(item.text)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(.body)
                        .foregroundStyle(.white)
                        .padding(14)
                        .background(
                            RoundedRectangle(cornerRadius: 14)
                                .fill(Color.blue.opacity(0.7))
                        )

                    Button {
                        dataTodoList.removeAll{$0.id == item.id}
                    } label: {
                        Image(systemName: "trash")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundStyle(.white)
                            .frame(width: 36, height: 36)
                            .background(
                                Circle()
                                    .fill(Color.red)
                            )
                    }
                }
            }
        }
        .padding()
    }

    
    
    
    
    
    
    
    var headerApp: some View {
        VStack(spacing: -20) {
            Text("Todo List")
                .font(.largeTitle)
                .bold()
                .padding()
                .foregroundStyle(Color.white)
            Text("Angelo Di Mauro")
                .foregroundStyle(Color.white.opacity(0.8))
        }
    }
    
    
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
