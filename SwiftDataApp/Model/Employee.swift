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
    @Relationship(deleteRule:.cascade,inverse: \Address.emp)
    var address : Address? = nil
    
    init(name: String, department: String, address: Address? = nil) {
        self.name = name
        self.department = department
        self.address = address
    }
}
