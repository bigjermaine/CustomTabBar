//
//  TabBarView3.swift
//  CustomTabBar
//
//  Created by Pratik on 15/10/22.
//

import SwiftUI

struct TabBarView3: View {
    @Binding var selectedTab: Tab
    var onSelect: ((Tab) -> Void)? = nil

    var body: some View {
        TabsLayoutView(selectedTab: $selectedTab, onSelect: onSelect)
            .padding()
            .background(
                Capsule()
                    .fill(.white)
            )
            .frame(height: 70)
            .shadow(radius: 30)
    }
}

fileprivate struct TabsLayoutView: View {
    @Binding var selectedTab: Tab
    var onSelect: ((Tab) -> Void)?
    @Namespace private var namespace

    var body: some View {
        HStack {
            ForEach(Tab.allCases) { tab in
                TabButton(tab: tab, selectedTab: $selectedTab, namespace: namespace, onSelect: onSelect)
            }
        }
    }

    private struct TabButton: View {
        let tab: Tab
        @Binding var selectedTab: Tab
        var namespace: Namespace.ID
        var onSelect: ((Tab) -> Void)?
        @State private var selectedOffset: CGFloat = 0
        @State private var rotationAngle: CGFloat = 0

        var body: some View {
            Button {
                let previousTab = selectedTab
                withAnimation(.easeInOut) {
                    HapticManager.shared.vibrateForSelection()
                    selectedTab = tab
                }
                onSelect?(tab)

                selectedOffset = -60
                if tab < previousTab {
                    rotationAngle += 360
                } else {
                    rotationAngle -= 360
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    selectedOffset = 0
                    if tab < previousTab {
                        rotationAngle += 720
                    } else {
                        rotationAngle -= 720
                    }
                }
            } label: {
                ZStack {
                    if isSelected {
                        Capsule()
                            .fill(tab.color.opacity(0.2))
                            .matchedGeometryEffect(id: "Selected Tab", in: namespace)
                    }
                    HStack(spacing: 10) {
                        Image(systemName: tab.icon)
                            .font(.system(size: 20, weight: .semibold, design: .rounded))
                            .foregroundColor(isSelected ? tab.color : .black.opacity(0.6))
                            .rotationEffect(.degrees(rotationAngle))
                            .scaleEffect(isSelected ? 1 : 0.9)
                            .animation(.easeInOut, value: rotationAngle)
                            .opacity(isSelected ? 1 : 0.7)
                            .padding(.leading, isSelected ? 20 : 0)
                            .padding(.horizontal, selectedTab != tab ? 10 : 0)
                            .offset(y: selectedOffset)
                            .animation(.default, value: selectedOffset)

                        if isSelected {
                            Text(tab.title)
                                .font(.system(size: 20, weight: .semibold, design: .rounded))
                                .foregroundColor(tab.color)
                                .padding(.trailing, 20)
                        }
                    }
                    .padding(.vertical, 10)
                }
            }
            .buttonStyle(.plain)
        }

        private var isSelected: Bool {
            selectedTab == tab
        }
    }
}

struct TabBarView3_Previews: PreviewProvider {
    static var previews: some View {
        TabBarView3(selectedTab: .constant(.home))
            .frame(height: 70)
            .padding(.horizontal)
    }
}
