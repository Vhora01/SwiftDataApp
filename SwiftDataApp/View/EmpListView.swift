//
//  EmpListView.swift
//  SwiftDataApp
//
//  Created by Prakash on 13/08/25.
//

import SwiftUI
import SwiftData

struct EmpListView: View {
    @Query(sort: \Employee.name, order: .forward) private var empArr: [Employee]
    var body: some View {
        List(empArr) { item in
            NavigationLink(value: item) {
                Text(item.name)
            }
        }
        .navigationTitle("Employee")
        .navigationDestination(for: Employee.self) { emp in
            AddEmpAddressView(employee: emp)
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink {
                    AddressListView()
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
    }
}

#Preview {
    NavigationStack{
        EmpListView()
            .modelContainer(PreviewDataContainer.empPreviewContainer)
    }
}
