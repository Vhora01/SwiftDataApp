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
}
