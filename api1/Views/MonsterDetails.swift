//
//  MonsterDetails.swift
//  api1
//
//  Created by Jason Douglas on 2/17/26.
//

import SwiftUI

struct MonsterDetails: View {
    var monsterName: String
    
    @State var monster: Monster?
    
    
    var body: some View {
        VStack{
            if let monster = monster {
                Text("Name: \(monster.name)")
                    .font(.largeTitle)
                Text("XP: \(monster.xp)")
                Text("Desc: \(monster.desc ?? "No Description")")
                Text("Armor Class: \(monster.armor_class[0].value)")
            } else {
                Text("No Monster Found")
            }
        }
        .padding()
        .task {
            await loadMonster()
        }
    }
    
    func loadMonster() async {
        do {
            let fetched = try await getMonster(name: monsterName)
            monster = fetched
        } catch {
            print("Failed to fetch monster:", error)
        }
    }
}

#Preview {
    MonsterDetails(monsterName: "blink-dog")
}
