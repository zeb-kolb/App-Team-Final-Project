//
//  SearchView.swift
//  App Team Final Project
//
//  Created by Z on 11/29/26.
//

import SwiftUI

struct SearchView: View {
    @Environment(\.dismiss) private var dismiss
    
    @State private var isPresented: Bool = false
    @State var searchString: String = ""
    
    @FocusState var isFocused: Bool
    
    let onSubmit: (String) -> Void
    
    var body: some View {
        NavigationStack {
            VStack {
                VStack {
                    Text("Search for a player \nbelow:")
                        .font(.system(size: 42, weight: .semibold))
                        .multilineTextAlignment(.leading)
                    
                    Divider()
                        .padding(.bottom, 14)
                    
                    TextField("EX: Michael Jordan", text: $searchString)
                        .font(.system(size: 30))
                        .multilineTextAlignment(.leading)
                        .foregroundStyle(.primary)
                        .focused($isFocused)
                }
                .onAppear {
                    isFocused = true
                }
                .padding(.horizontal, 15)
                .padding(.top, 150)
                
                Spacer()
            }
            .background(.ultraThinMaterial.opacity(0.85))
            .navigationTitle("Player Search")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction, content: {
                    Button("Close", systemImage: "xmark") {
                            dismiss()
                        }
                })
                
                ToolbarItem(placement: .confirmationAction, content: {
                    Button("Confirm", systemImage: "checkmark") {
                        onSubmit(searchString)
                        dismiss()
                        }
                    .disabled(searchString.isEmpty)
                })
            }
        }
        
        
        
    }
    
    
}


