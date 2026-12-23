//
//  GridModel.swift
//  xoxGame
//
//  Created by Yakup Kavak on 9.12.2026.
//

import SwiftUI

struct GridModel: Hashable, Identifiable {
    var id: UUID = UUID()
    var station: GridStation
    var labelType: GridLabelType
}
