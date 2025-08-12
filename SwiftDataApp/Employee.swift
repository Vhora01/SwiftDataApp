//
//  Employee.swift
//  SwiftDataApp
//
//  Created by Prakash on 06/08/25.
//

import SwiftData

@Model
class Employee:Hashable{
    var name:String
    var department:String
    
    init(name: String, department: String) {
        self.name = name
        self.department = department
    }
}
