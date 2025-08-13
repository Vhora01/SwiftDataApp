//
//  AddressListView.swift
//  SwiftDataApp
//
//  Created by Prakash on 13/08/25.
//

import SwiftUI
import SwiftData

struct AddressListView: View {
    @Environment(\.modelContext) private var context
    @Query private var address :[Address]
    var body: some View {
        List(address , id: \.self) { add in
            VStack(alignment:.leading, spacing: 10){
                HStack {
                    Text(add.emp?.name ?? "")
                    Spacer()
                    Text(add.emp?.department ?? "")
                }.font(.title)
                    .bold()
                
                VStack(alignment:.leading){
                    Text(add.address)
                    Text(add.city)
                    Text(add.state)
                }
            }
        }
    }
}

#Preview {
    NavigationStack{
        AddressListView()
            .modelContainer(PreviewDataContainer.addressPreviewContainer)
    }
}
