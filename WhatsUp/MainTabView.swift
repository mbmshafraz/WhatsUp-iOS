//
//  MainTabView.swift
//  WhatsUp
//
//  Created by Shafraz Buhary on 2025-10-01.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab: Tab = .updates

    init() {
        makeTabBarOpaque()
    }
    
    var body: some View {
        TabView(selection: $selectedTab) {
            tabItamView(Tab.updates.title)
                .tabItem { Label(Tab.updates.title, systemImage: Tab.updates.icon) }
                .tag(Tab.updates)

            tabItamView(Tab.calls.title)
                .tabItem { Label(Tab.calls.title, systemImage: Tab.calls.icon) }
                .tag(Tab.calls)

            tabItamView(Tab.communities.title)
                .tabItem { Label(Tab.communities.title, systemImage: Tab.communities.icon) }
                .tag(Tab.communities)

            tabItamView(Tab.chats.title)
                .tabItem { Label(Tab.chats.title, systemImage: Tab.chats.icon) }
                .tag(Tab.chats)

            tabItamView(Tab.settings.title)
                .tabItem { Label(Tab.settings.title, systemImage: Tab.settings.icon) }
                .tag(Tab.settings)
        }
    }
    
    private func makeTabBarOpaque() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
}

extension MainTabView {
    private func tabItamView(_ title: String) -> some View {
        ScrollView {
            VStack {
                ForEach(0..<120) { index in
                    Text("\(title) \(index)")
                        .bold()
                        .frame(maxWidth: .infinity)
                        .frame(height: 120)
                        .background(Color.green.opacity(0.5))
                }
            }
        }
    }
    
    private enum Tab: String {
        case updates, calls, communities, chats, settings
        
        fileprivate var title: String {
            return rawValue.capitalized
        }
        
        fileprivate var icon: String {
            switch self {
            case .updates:
                return "circle.dashed.inset.filled"
            case .calls:
                return "phone"
            case .communities:
                return "person.3"
            case .chats:
                return "message"
            case .settings:
                return "gear"
            }
        }
    }
}

#Preview {
    MainTabView()
}
