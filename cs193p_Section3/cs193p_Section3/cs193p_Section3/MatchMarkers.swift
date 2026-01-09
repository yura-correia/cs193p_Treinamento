//
//  MatchMarkers.swift
//  cs193p_Section3
//
//  Created by Yura on 19/12/25.
//

import SwiftUI

enum Match {
    case nomatch
    case exact
    case inexact
}

struct MatchMarkers: View {
    var matches: [Match]
    var body: some View {
        HStack {
            VStack {
                matchMarker(peg: 0)
                matchMarker(peg: 1)
            }
            VStack {
                matchMarker(peg: 2)
                matchMarker(peg: 3)
            }
        }
    }

    func matchMarker(peg: Int) -> some View {
        let exactCount: Int = matches.count(where: { match in match == .exact })
        let foundCount: Int = matches.count(where: { match in match != .nomatch })
        return Circle()
            .fill(exactCount > peg ? Color.primary : Color.clear) //is exact count greater than peg? if so do the first thing, if else do the second thing.
            .strokeBorder(foundCount > peg ? Color.primary : Color.clear, lineWidth: 2).aspectRatio(1, contentMode: .fit)  //if exactCount is greater than peg then use Color.primary, otherwise use Color.clear (color to draw nothing)

    }
}

#Preview {
    MatchMarkers(matches: [.exact, .inexact, .nomatch])
}

//functional UI design
//given a marker position called peg, decide how this marker should look
//for a given marker position (peg), return a SwiftUI view, describe/design a view.
//matches é o resultado de comprar the guess of the player with

//In Swift, if you have a func and you have a one line of code it's ok to not use return, ex: return circle. It's açucar sintático.
//ternary operator = x > y ? statement_1 : statement_2
