//
//  ContentView.swift
//  SwiftDataApp
//
//  Created by Prakash on 06/08/25.
//

import SwiftUI
import SwiftData

struct EmployeeListView: View {
    @Environment(\.modelContext) private var context
//    @Query()
    @Query(sort: \Employee.name, order: .forward) private var empArr: [Employee]
    @State private var empName:String = ""
    @State private var deptName:String = ""
    
    @State private var isShowAlert : Bool = false
    
    var isEmpRequirementFulfill : Bool{
        empName.isEmpty ? false : deptName.isEmpty ? false : true
    }
    
    
    var body: some View {
        VStack {
            ScrollView {
                ForEach(empArr,id: \.self){ emp in
                    NavigationLink {
                        EditView(employee: emp)
                    } label: {
                        EmpListCell(name: emp.name, dept: emp.department){
                            context.delete(emp)
                            try! context.save()
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity,maxHeight: .infinity)
            .scrollIndicators(.hidden)
        }
        .padding()
        .navigationTitle(!empArr.isEmpty ? "Employee" : "")
        .toolbar(content: {
//            if empArr.isEmpty{
                ToolbarItem {
                    Button {
                        isShowAlert.toggle()
                    } label: {
                        Image(systemName: "plus")
                            .imageScale(.large)
                    }
                }
//            }
        })
        .overlay {
            if empArr.isEmpty{
                ContentUnavailableView("Employee", systemImage: "heart.circle", description: Text("No Employee yet. Add one to get started."))
            }
        }
        .alert("Add Employee", isPresented: $isShowAlert) {
//            VStack {
                TextField("Enter Employee",text: $empName)
                TextField("Enter Department",text: $deptName)
                Button {
                    guard isEmpRequirementFulfill else {return}
                    context.insert(Employee(name: empName, department: deptName))
                    try! context.save()
                    empName = ""
                    deptName = ""
                } label: {
                    Text("Save")
                }
                Button {
                } label: {
                    Text("Cancel")
                }
//            }
            
        }
    }
}



#Preview("With Employee Data") {
    NavigationStack {
        EmployeeListView()
    }
    .modelContainer(PreviewDataContainer.empPreviewContainer)
}

#Preview ("Without Employee Data"){
    NavigationStack {
        EmployeeListView()
    }
}
