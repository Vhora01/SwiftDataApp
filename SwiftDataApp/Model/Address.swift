//
//  Address.swift
//  SwiftDataApp
//
//  Created by Prakash on 13/08/25.
//

import Foundation
import SwiftData

@Model
final class Address{
    var address : String
    var city : String
    var state : String
    var emp:Employee?
    
    init(address: String, city: String, state: String, emp: Employee? = nil) {
        self.address = address
        self.city = city
        self.state = state
        self.emp = emp
    }
}
