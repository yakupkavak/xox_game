//
//  GridCellUI.swift
//  xoxGame
//
//  Created by Yakup Kavak on 20.10.2026.
//

import SwiftUI

private extension GridCellUI {
    enum Constants {
        static var padding = 16
    }
}

struct GridCellUI: View {
    
    // MARK: - PROPERTIES
    
    @Binding var station: GridStation
    var gridType: GridLabelType
    
    // MARK: - UI
    
    var body: some View {
        switch station {
        case .idle:
            EmptyView()
        case .x:
            Image(.close2).modifier(MyGridImageModifier())
        case .o:
            Image(.o).modifier(MyGridImageModifier())
        }
    }
}

#Preview {
    GridCellUI(station: .constant(.x), gridType: .black)
}
