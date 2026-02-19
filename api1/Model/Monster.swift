//
//  Monster.swift
//  api1
//
//  Created by Jason Douglas on 2/12/26.
//

import Foundation


struct MonsterList: Hashable, Codable {
    var count: Int
    var results: [MonsterItem]
}

struct MonsterItem: Hashable, Codable {
    var name: String
    var url: String
}

struct Monster: Hashable, Codable {
    var index: String
    var name: String
    var desc: String?
    var xp: Int
    var armor_class: [ArmorClass]
    var image: String
}

struct ArmorClass: Hashable, Codable {
    var type: String
    var value: Int
}
