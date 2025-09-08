//
//  DataManager.swift
//  Income
//
//  Created by Atharv Dwivedi on 08/09/25.
//

import Foundation
import CoreData

//Singleton
class DataManager {
    
    let container = NSPersistentContainer(name: "IncomeData")
    static let shared = DataManager()
    
    private init() {
        container.loadPersistentStores { storeDescription, error in
            if let error = error {
                print(error.localizedDescription)
            }
        }
    }
    
}
