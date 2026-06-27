import SwiftUI

struct MainAppView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        ZStack {
            // Tab content
            Group {
                switch appState.activeTab {
                case .home:     HomeView()
                case .progress: ProgressView()
                case .quests:   QuestsView()
                case .party:    PartyView()
                case .profile:  ProfileView()
                }
            }
            .id(appState.activeTab)
            .transition(.opacity.combined(with: .offset(y: 8)))
            .animation(.easeInOut(duration: 0.25), value: appState.activeTab)

            // Overlays
            if let overlay = appState.overlay {
                switch overlay {
                case .detail(let id):
                    SkillDetailView(skillId: id)
                        .transition(.opacity)
                        .animation(.easeInOut(duration: 0.25), value: appState.overlay)
                case .session:
                    SessionView()
                        .transition(.move(edge: .bottom))
                        .animation(.spring(response: 0.35, dampingFraction: 0.85), value: appState.overlay)
                case .unlock:
                    UnlockView()
                        .transition(.opacity)
                        .animation(.easeInOut(duration: 0.4), value: appState.overlay)
                }
            }

            // Tab bar (hidden during overlays)
            if appState.overlay == nil {
                VStack {
                    Spacer()
                    ESTabBar()
                        .padding(.horizontal, 12)
                        .padding(.bottom, 6)
                }
            }

            // Toast
            if let msg = appState.toastMessage {
                VStack {
                    Spacer()
                    Text(msg)
                        .font(ESFont.sans(13, weight: .medium))
                        .foregroundColor(.white)
                        .padding(.horizontal, 18).padding(.vertical, 11)
                        .background(ESColor.ink)
                        .clipShape(RoundedRectangle(cornerRadius: 13))
                        .shadow(color: .black.opacity(0.22), radius: 12, y: 8)
                        .transition(.asymmetric(
                            insertion: .opacity.combined(with: .offset(y: 8)),
                            removal: .opacity.combined(with: .offset(y: -6))
                        ))
                        .padding(.bottom, 118)
                }
                .animation(.easeInOut(duration: 0.25), value: appState.toastMessage)
            }
        }
        .background(ESColor.background)
        .ignoresSafeArea(edges: .bottom)
    }
}

// MARK: - Tab Bar

struct ESTabBar: View {
    @EnvironmentObject var appState: AppState

    private let items: [(tab: AppTab, icon: String, label: String)] = [
        (.home,     "house",           "Home"),
        (.progress, "chart.bar",       "Progress"),
        (.quests,   "checkmark.square","Quests"),
        (.party,    "person.3",        "Party"),
        (.profile,  "person.circle",   "Profile"),
    ]

    var body: some View {
        HStack(spacing: 0) {
            ForEach(items, id: \.tab) { item in
                let active = appState.activeTab == item.tab
                Button { appState.navigate(to: item.tab) } label: {
                    VStack(spacing: 4) {
                        ZStack(alignment: .top) {
                            RoundedRectangle(cornerRadius: 2)
                                .fill(active ? ESColor.accent : .clear)
                                .frame(width: 22, height: 3)
                                .offset(y: -8)
                            Image(systemName: item.icon)
                                .font(.system(size: 21, weight: active ? .semibold : .regular))
                        }
                        Text(item.label)
                            .font(ESFont.sans(10, weight: active ? .semibold : .medium))
                    }
                    .foregroundColor(active ? ESColor.accent : ESColor.muted)
                    .frame(maxWidth: .infinity)
                    .padding(.top, 14)
                }
                .buttonStyle(.plain)
            }
        }
        .background(
            ZStack {
                ESColor.background.opacity(0.92)
                Rectangle().fill(.ultraThinMaterial)
            }
            .ignoresSafeArea(edges: .bottom)
        )
        .overlay(Rectangle().frame(height: 1).foregroundColor(ESColor.border), alignment: .top)
        .frame(height: 88)
    }
}
