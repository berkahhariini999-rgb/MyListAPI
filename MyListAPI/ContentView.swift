//
//  ContentView.swift
//  MyListAPI
//
//  Created by Iqbal Alhadad on 22/10/25.
//

import SwiftUI

struct ContentView: View {
  @State var courses: [Course] = []
    var body: some View {
        if courses.count == 0 {
//            Text("We are on it")
//            .onAppear{getCourses()}
            VStack {
                ProgressView()
                    .padding()
                Text("We are out grabbing courses....")
            }
            .foregroundStyle(Color .purple)
            .onAppear{getCourses()}
        } else {
            List(courses) { course in
                Text(course.title)
                
            }
        }
    }
    
    func getCourses(){
        if let apiURL = URL(string: "https://zappycode.com/api/courses?format=json") {
            var request = URLRequest(url: apiURL)
            request.httpMethod = "GET"
            
            URLSession.shared.dataTask(with: request) { data, response, error in
                if let courseData = data {
//                    print(String(data: courseData, encoding: .utf8) ?? "Error")
                    
                    if let coursesFromAPI = try? JSONDecoder().decode([Course].self, from: courseData) {
                        courses = coursesFromAPI
                        print(courses)
                    }
                   
                }
            }.resume()
        }
      
    }
}

#Preview {
    ContentView()
}
