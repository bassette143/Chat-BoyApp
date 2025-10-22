//
//  ContentView.swift
//  Chat-BoyApp
//
//  Created by Griselda Bassette on 10/20/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            AnnouncementsView()
                .tabItem {
                    Label("News", systemImage: "megaphone")
                }
            
            //Game Schedule
            ScheduleView()
                .tabItem {
                    Label("Schedule", systemImage: "calender")
                }
            //Equipment Check-in/out
            
            EquipmentChecklistView()
                .tabItem {
                    Label("Equipment", systemImage: "checklist")
                }
            
            //Business Manager
            
            BusinessManagerView()
                .tabItem {
                    Label("Business", systemImage: "dollarsign.circle")
                }
            //certifications tracker
            
            CertificationsView()
                .tabItem {
                    Label("Certs", systemImage: "checkmark.seal")
                }
            //Sportsmanuel for coaches
            SportsManualsView()
                .tabItem {
                    Label("Manuals", systemImage: "book")
                }
            
        }
        .tint(.blue)
        
    }
}
#Preview {
    ContentView()
}
