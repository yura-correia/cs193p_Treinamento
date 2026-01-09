//
//  PegView.swift
//  cs193p_Final
//
// Created by Yura  on 4/01/26.
//
import SwiftUI

struct PegView: View {
    // MARK: Data In
    let peg: Peg

    // MARK: - Body

    let pegShape = Circle()

    var body: some View {
        pegShape
            .contentShape(pegShape)
            .aspectRatio(1, contentMode: .fit)
            .foregroundStyle(peg)
    }
}

#Preview {
    PegView(peg: Color.blue)
        .padding()
}
