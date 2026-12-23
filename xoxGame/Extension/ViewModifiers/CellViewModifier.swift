//
//  CellViewModifier.swift
//  xoxGame
//
//  Created by Yakup Kavak on 9.12.2026.
//

import SwiftUI

struct MyGridImageModifier: ImageModifier {
    func body(image: Image) -> some View {
        image.resizable().scaledToFit().padding()
    }
}
