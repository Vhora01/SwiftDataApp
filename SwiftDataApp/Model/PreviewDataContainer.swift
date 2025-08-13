//
//  PreviewDataContainer.swift
//  SwiftDataApp
//
//  Created by Prakash on 12/08/25.
//

import Foundation
import SwiftData

@MainActor
class PreviewDataContainer {
    static let empPreviewContainer : ModelContainer = {
        do{
            let container = try ModelContainer(for: Employee.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
            container.mainContext.insert(Employee(name: "Prakash", department: "Computer"))
            container.mainContext.insert(Employee(name: "Alina", department: "HR"))
            return container
        }catch{
            fatalError("Unable to initialize container")
        }
    }()
    static let addressPreviewContainer : ModelContainer = {
        do{
            let container = try ModelContainer(for: Address.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
            
            let address = Address(address: "E/101,Hiradhancity", city: "Ahmedabad", state: "Gujarat", emp: Employee(name: "Prakash", department: "Computer"))
            let address1 = Address(address: "E/102,Hiradhancity", city: "Ahmedabad", state: "Gujarat", emp: Employee(name: "Alina", department: "HR"))
            container.mainContext.insert(address)
            container.mainContext.insert(address1)
            return container
        }catch{
            fatalError("Unable to initialize container")
        }
    }()
}
