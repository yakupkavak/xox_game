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
        
        let backgroundColor: Color = {
            if #available(iOS 17.0, *) {
                return Color(gridType == .black ? Color.blackGrid : Color.whiteGrid)
            } else {
                return Color(gridType == .black ? "blackGrid" : "whiteGrid")
            }
        }()
        
        ZStack {
            switch station {
            case .idle:
                backgroundColor
                    .frame(width: 100,height: 100)
            case .x:
                Image(.close2).modifier(MyGridImageModifier()).zIndex(1.2).background(backgroundColor)
                    .frame(width: 100,height: 100)
            case .o:
                Image(.o).modifier(MyGridImageModifier()).zIndex(1.2).background(backgroundColor)
                    .frame(width: 100,height: 100)
            }
            
        }.overlay(BorderBackground())
    }
}

// TODO: CORNER RADIUS

struct BorderBackground: View {
    var body: some View {
        ZStack {
            HStack(spacing: 0) {
                Rectangle().fill(Color(.borderGrid)).frame(width: 3)
                Spacer(minLength: 0)
                Rectangle().fill(Color(.borderGrid)).frame(width: 3)
            }
            
            VStack(spacing: 0){
                Rectangle().fill(Color(.borderGrid)).frame(height: 3)
                Spacer(minLength: 0)
                Rectangle().fill(Color(.borderGrid)).frame(height: 3)
            }
        }.allowsTightening(false)
    }
}

#Preview {
    VStack{
        GridCellUI(station: .constant(.x), gridType: .black).padding()
        GridCellUI(station: .constant(.o), gridType: .white).padding()
        GridCellUI(station: .constant(.idle), gridType: .black).padding()
    }
}
