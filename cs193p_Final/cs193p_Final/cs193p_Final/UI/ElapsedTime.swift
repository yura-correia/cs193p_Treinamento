//
//  ElapsedTime.swift
//  cs193p_Final
//
// Created by Yura  on 4/01/26.
//
import SwiftUI

struct ElapsedTime: View {
    let startTime: Date
    let endTime: Date?

    var body: some View {
        if let endTime {
            Text(endTime, format: .offset(to: startTime, allowedFields: [.minute, .second]))
        } else {
            Text(TimeDataSource<Date>.currentDate, format: .offset(to: startTime, allowedFields: [.minute, .second]))
        }
    }
}
//
//#Preview {
//    ElapsedTime()
//}
