//
//  SwiftDataAppApp.swift
//  SwiftDataApp
//
//  Created by Prakash on 06/08/25.
//

import SwiftUI
import SwiftData
@main
struct SwiftDataAppApp: App {
    var body: some Scene {
        WindowGroup {
            EmployeeListView()
                .modelContainer(for:Employee.self,isAutosaveEnabled: true)
        }
    }
}
