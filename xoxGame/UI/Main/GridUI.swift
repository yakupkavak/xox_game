//
//  GridUI.swift
//  xoxGame
//
//  Created by Yakup Kavak on 20.10.2026.
//

import SwiftUI

private extension GridUI {
    enum Constants {
        static let hPadding = 30
    }
    enum User {
        case x
        case o
    }
}

struct GridUI: View {
    
    // MARK: - PROPERTIES
    
    @State private var user: User = .x
    @State private var cellList: [GridModel] = {
        var items: [GridModel] = []
        for i in (0...8) {
            items.append(GridModel(station: .idle, labelType: i % 2 == 0 ? .black : .white))
            print("\(i)")
        }
        return items
    }()
    let columns = [
        GridItem(.fixed(100), spacing: 4),
        GridItem(.fixed(100), spacing: 4),
        GridItem(.fixed(100), spacing: 4)
      ]
    
    // MARK: - UI
    
    var body: some View {
        VStack {
            LazyVGrid(columns: columns) {
                ForEach($cellList) { cell in
                    GridCellUI(station: cell.station, gridType: cell.labelType.wrappedValue).onTapGesture {
                        clickCell(cell.wrappedValue)
                    }
                }
            }
            Text(user == .o ? "Player O" : "Player X")
                .playerText()
        }
        
    }
}

// MARK: - PRIVATE HELPERS

private extension GridUI {
    func clickCell(_ model: GridModel){
        guard model.station == .idle, let index = cellList.firstIndex(where: {$0.id == model.id}) else {
            return
        }
        cellList[index].station = user == .x ? .x : .o
        user = (user == .x) ? .o : .x
    }
}

#Preview {
    GridUI()
}
