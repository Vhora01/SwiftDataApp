//
//  HomeView.swift
//  SwiftDataApp
//
//  Created by Prakash on 13/08/25.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        let arr = ["DRUD Demo","One-To-One Relationship"]
        VStack{
            List {
                ForEach(arr,id: \.self){ item in
                    NavigationLink(value: item) {
                        Text(item)
                    }
                }
            }
            .navigationTitle("SwiftData App")
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(for: String.self) { value in
                if value == "DRUD Demo"{
                    EmployeeListView()
                }else if value == "One-To-One Relationship"{
                    EmpListView()
                }
            }
        }
    }
}

#Preview {
    NavigationStack{
        HomeView()
    }
}
