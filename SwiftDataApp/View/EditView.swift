//
//  EditView.swift
//  SwiftDataApp
//
//  Created by Prakash on 13/08/25.
//

import SwiftUI
import SwiftData

struct EditView: View {
    @State var employee : Employee
    @State private var isEdit : Bool = true
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        ZStack{
            Color.black.opacity(0.2)
                .ignoresSafeArea()
            VStack{
                Form {
                    TextField("Enter Name", text: $employee.name)
                        .disabled(isEdit)
                        
                    TextField("Enter Department", text: $employee.department)
                        .disabled(isEdit)
                    HStack{
                        Spacer()
                        Button{
                            isEdit ? isEdit = false : dismiss()
//                            isEdit.toggle()
                        }label: {
                            Text( isEdit ? "Edit" : "Save")
                        }
                        .buttonStyle(.borderedProminent)
                        Spacer()
                    }
                }
                
            }
            .navigationTitle("Edit Detail")
            .navigationBarBackButtonHidden()
            .toolbar {
                if isEdit{
                    ToolbarItem(placement: .topBarLeading) {
                        Button("Back") {
                            dismiss()
                        }
                    }
                }
            }
        }
    }
}

//#Preview {
//    let data = PreviewDataContainer.empPreviewContainer
//    data.mainContext.
//    EditView()
//}


struct EditDetailScreen : View {
    @Environment(\.modelContext) private var context
//    @State private var employee : Employee?
    @Query(sort: \Employee.name, order: .forward) private var empArr: [Employee]
    var body: some View {
        VStack{
            //if let emp = employee{
            EditView(employee: empArr[0])
            //}
        }
//        .onAppear(){
//            employee = empArr[0]
//        }
    }
}


#Preview {
    EditDetailScreen()
        .modelContainer(PreviewDataContainer.empPreviewContainer)
}
