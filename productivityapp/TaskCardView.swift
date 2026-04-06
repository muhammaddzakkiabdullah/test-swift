//
//  TaskCardView.swift
//  productivityapp
//
//  Created by Muhammad Dzakki Abdullah on 31/03/26.
//

import SwiftUI
import SwiftData

struct TaskCardView: View {
    var item: Item

    var body: some View {
        HStack {
            Text(item.title)
                .font(.headline)

            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(radius: 2)
    }
}
