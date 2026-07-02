//
//  TodoEditorView.swift
//  Todo
//
//  Created by Rishan-Scalgo on 02/07/26.
//

import SwiftUI

struct TodoEditorView: View {
   let title: String
   @Binding var draft: TodoDraft
   let validationMessage: String?
   let onCancel: () -> Void
   let onSave: () async -> Void

   var body: some View {
       NavigationStack {
           Form {
               Section("Details") {
                   TextField("Title", text: $draft.title)
                   TextField("Description", text: $draft.description, axis: .vertical)
                       .lineLimit(3...6)

                   if let validationMessage {
                       Text(validationMessage)
                           .font(.footnote)
                           .foregroundStyle(.red)
                   }
               }

               Section {
                   Toggle("Completed", isOn: $draft.isCompleted)
               }
           }
           .navigationTitle(title)
           .navigationBarTitleDisplayMode(.inline)
           .toolbar {
               ToolbarItem(placement: .cancellationAction) {
                   Button("Cancel", action: onCancel)
               }
               ToolbarItem(placement: .confirmationAction) {
                   Button("Save") {
                       Task {
                           await onSave()
                       }
                   }
               }
           }
       }
   }
}

