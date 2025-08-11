//
//  EmpListCell.swift
//  SwiftDataApp
//
//  Created by Prakash on 11/08/25.
//

import SwiftUI

struct EmpListCell : View {
    let name: String
    let dept:String
    let completion: ()->Void
    var body: some View {
        VStack(spacing: 5){
            
            HStack{
                VStack(alignment:.leading,spacing: 5){
                    Text(name)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text(dept)
                        .font(.subheadline)
                }
                Spacer()
                Image(systemName: "trash")
                    .imageScale(.large)
                    .onTapGesture {
                        completion()
                    }
            }
            
        }
        .padding()
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .shadow(color: .black.opacity(0.5),radius:5,x: 10,y:10)
    }
}


#Preview {
    EmpListCell(name: "Prakash", dept: "Computer", completion: {
        
    })
}
