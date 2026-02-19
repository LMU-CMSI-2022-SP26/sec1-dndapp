//
//  DNDapi.swift
//  api1
//
//  Created by Jason Douglas on 2/12/26.
//

import Foundation

let DNDAPI_root = "https://www.dnd5eapi.co/api/2014"
let DNDAPI_endpoint = "\(DNDAPI_root)/monsters"

enum DNDAPIError: Error {
    case monsterNotFound
    case unexpectedAPIError
}

func getMonster(name: String) async throws -> Monster {
    guard let url = URL(string: "\(DNDAPI_endpoint)/\(name)") else {
        fatalError("Should never happen, but just in case…URL didn’t work 😔")
    }
    
    let (data, _) = try await URLSession.shared.data(from: url)
    if let decodedMonster = try? JSONDecoder().decode(Monster.self, from: data) {
        return decodedMonster
    } else {
        throw DNDAPIError.monsterNotFound
    }
}

func getMonsterList() async throws -> MonsterList {
    guard let url = URL(string: DNDAPI_endpoint) else {
        fatalError("Should never happen, but just in case…URL didn’t work 😔")
    }
    
    let (data, _) = try await URLSession.shared.data(from: url)
    if let decodedMonsterList = try? JSONDecoder().decode(MonsterList.self, from: data) {
        return decodedMonsterList
    }
    else {
        throw DNDAPIError.unexpectedAPIError
    }
}


