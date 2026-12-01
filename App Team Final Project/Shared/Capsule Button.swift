//
//  Capsule Button.swift
//  App Team Final Project
//
//  Created by Z on 11/29/26.
//

import SwiftUI

struct Capsule_Button: View {
    let label: String
    let tint: Color
    let action: () -> Void
    let prominent: Bool

    var body: some View {
        let button = Button(action: action) {
            Text(label)
                .font(.system(size: 20, weight: .medium))
                .frame(maxWidth: .infinity, maxHeight: 52)
        }
        .buttonStyle(.plain)
        .padding(.vertical, 4)

        if prominent {
            button.buttonStyle(.glassProminent).glassEffect(
                .regular.tint(tint.opacity(0.8)).interactive(),
                in: .capsule
            )
        } else {
            button.glassEffect(
                .regular.tint(tint.opacity(0.45)).interactive(),
                in: .capsule
            )
        }
    }
}

#Preview {
    Capsule_Button(
        label: "Example Action",
        tint: .accentColor,
        action: {},
        prominent: false
    )
}
