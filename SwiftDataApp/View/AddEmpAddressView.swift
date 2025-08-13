//
//  AddEmpAddressView.swift
//  SwiftDataApp
//
//  Created by Prakash on 13/08/25.
//

import SwiftUI
import SwiftData

struct AddEmpAddressView: View {
    @State var employee : Employee
    @State private var address : String = ""
    @State private var city : String = ""
    @State private var state : String = ""
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context

    var isFormValid : Bool {
        !address.isEmpty && !city.isEmpty && !state.isEmpty
    }
    var body: some View {
        Form {
            Section {
                TextField("",text: $employee.name)
                    .disabled(true)
                TextField("",text: $employee.department)
                    .disabled(true)
            } header: {
                Text("Employee Detail")
            }
            
            Section{
                TextField("address",text: $address)
                TextField("city",text: $city)
                TextField("state",text: $state)
            }header: {
                Text("Employee Address")
            }
            
            if isFormValid{
                HStack{
                    Spacer()
                    Button {
                        saveAddress()
                    } label: {
                        Text("Save")
                    }
                    Spacer()
                }
            }
        }
        .navigationTitle("Fill Address")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func saveAddress(){
        let addess = Address(address: address, city: city, state: state)
        addess.emp = employee
        context.insert(addess)
        try! context.save()
        dismiss()
    }
}

//#Preview {
//    AddEmpAddressView()
//}

struct AddAddressScreen : View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Employee.name, order: .forward) private var empArr: [Employee]
    var body: some View {
        VStack{
            AddEmpAddressView(employee: empArr[0])
        }
    }
}


#Preview {
    NavigationStack{
        AddAddressScreen()
            .modelContainer(PreviewDataContainer.empPreviewContainer)
    }
}
