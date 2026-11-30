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
    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.system(size: 17, weight: .medium))
                .frame(maxWidth: .infinity, maxHeight: 52)
        }
        .buttonStyle(.plain)
        .background {
            Capsule()
                .fill(.ultraThinMaterial)
                .fill(tint)
                .glassEffect()
        }
    }
}

#Preview {
    Capsule_Button(
        label: "Example Action",
        tint: .accentColor,
        action: {}
    )
}
