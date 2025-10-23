//
//  Course.swift
//  MyListAPI
//
//  Created by Iqbal Alhadad on 23/10/25.
//

import Foundation

struct Course : Identifiable, Codable {
    var id: Int
    var image: String
    var title: String
    var subtitle: String
}
