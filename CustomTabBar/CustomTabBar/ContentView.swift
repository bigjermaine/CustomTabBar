//
//  ContentView.swift
//  CustomTabBar
//
//  Created by Pratik on 14/10/22.
//

import SwiftUI

let backgroundColor = Color(white: 0.92)

enum TabBarStyle: String, CaseIterable, Identifiable {
    case floating = "Floating"
    case neumorphic = "Neumorphic"
    case expanding = "Expanding"

    var id: String { rawValue }
}

struct ContentView: View {
    @State private var selectedTab: Tab = .home
    @State private var tabBarStyle: TabBarStyle = .floating

    var body: some View {
        ZStack {
            backgroundColor
                .ignoresSafeArea()

            VStack(spacing: 0) {
                Picker("Style", selection: $tabBarStyle) {
                    ForEach(TabBarStyle.allCases) { style in
                        Text(style.rawValue).tag(style)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .padding(.top, 12)

                TabContentView(tab: selectedTab)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .animation(.easeInOut(duration: 0.25), value: selectedTab)

                selectedTabBar
                    .padding(.horizontal)
                    .padding(.bottom, 8)
            }
        }
    }

    @ViewBuilder
    private var selectedTabBar: some View {
        switch tabBarStyle {
        case .floating:
            TabBarView1(selectedTab: $selectedTab)
        case .neumorphic:
            TabBarView2(selectedTab: $selectedTab)
        case .expanding:
            TabBarView3(selectedTab: $selectedTab)
        }
    }
}

private struct TabContentView: View {
    let tab: Tab

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: tab.icon)
                .font(.system(size: 56, weight: .semibold, design: .rounded))
                .foregroundColor(tab.color)
                .symbolRenderingMode(.hierarchical)

            Text(tab.title)
                .font(.system(size: 32, weight: .bold, design: .rounded))

            Text(subtitle)
                .font(.system(size: 16, weight: .medium, design: .rounded))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .id(tab)
        .transition(.opacity.combined(with: .scale(scale: 0.98)))
    }

    private var subtitle: String {
        switch tab {
        case .home:
            return "Your personalized feed and daily overview."
        case .game:
            return "Browse games, scores, and recent activity."
        case .apps:
            return "Manage installed apps and shortcuts."
        case .movie:
            return "Watchlists, trailers, and recommendations."
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
