//
//  Item.swift
//  productivityapp
//
//  Created by Muhammad Dzakki Abdullah on 31/03/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var title: String
    var timestamp: Date

    init(title: String, timestamp: Date) {
        self.title = title
        self.timestamp = timestamp
    }
}
