//
//  TextModifier.swift
//  xoxGame
//
//  Created by Yakup Kavak on 23.12.2026.
//

import SwiftUI

struct PlayerTextModifier: ViewModifier {
    
    func body(content: Content) -> some View {
        content
            .font(.system(size: 32, weight: .heavy))
            .foregroundStyle(.playerText)
    }
}

