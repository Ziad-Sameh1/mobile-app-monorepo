import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var appState: AppState

    private var ob: OnboardingState { appState.onboarding }

    var body: some View {
        ZStack(alignment: .bottom) {
            ESColor.background.ignoresSafeArea()

            VStack(spacing: 0) {
                // Progress header
                if ob.showHeader {
                    HStack(spacing: 14) {
                        Button { ob.back() } label: {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(ESColor.ink)
                                .frame(width: 34, height: 34)
                                .background(Color.white)
                                .clipShape(RoundedRectangle(cornerRadius: 11))
                                .overlay(RoundedRectangle(cornerRadius: 11).stroke(ESColor.border, lineWidth: 1))
                        }
                        .buttonStyle(.plain)

                        GeometryReader { geo in
                            ZStack(alignment: .leading) {
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(ESColor.inputBg)
                                    .frame(height: 6)
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(ESColor.accent)
                                    .frame(width: geo.size.width * ob.progress, height: 6)
                                    .animation(.easeInOut(duration: 0.4), value: ob.progress)
                            }
                        }
                        .frame(height: 6)

                        Text(ob.stepLabel)
                            .font(ESFont.mono(11))
                            .foregroundColor(ESColor.muted)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 64)
                    .padding(.bottom, 0)
                }

                // Step content — GeometryReader gives Spacers real height so Welcome/Loading can center
                GeometryReader { geo in
                    ScrollView(showsIndicators: false) {
                        Group {
                            switch ob.step {
                            case 0: WelcomeStepView()
                            case 1: BasicsStepView(profile: Binding(get: { ob.profile }, set: { ob.profile = $0 }))
                            case 2: AvatarStepView(profile: Binding(get: { ob.profile }, set: { ob.profile = $0 }))
                            case 3: GoalsStepView(goals: Binding(get: { ob.profile.goals }, set: { ob.profile.goals = $0 }))
                            case 4: EquipmentStepView(equipment: Binding(get: { ob.profile.equipment }, set: { ob.profile.equipment = $0 }))
                            case 5: CalibrationStepView(calibration: Binding(get: { ob.calibration }, set: { ob.calibration = $0 }))
                            case 6: ScheduleStepView(profile: Binding(get: { ob.profile }, set: { ob.profile = $0 }))
                            case 7: LoadingStepView()
                            case 8: ResultsStepView(name: ob.profile.name, stats: appState.userProgress.attributes, goals: ob.profile.goals)
                            default: EmptyView()
                            }
                        }
                        .id(ob.step)
                        .transition(.opacity)
                        .animation(.easeInOut(duration: 0.2), value: ob.step)
                        .padding(.horizontal, 20)
                        .padding(.top, ob.showHeader ? 20 : 0)
                        .padding(.bottom, 120)
                        .frame(maxWidth: .infinity, minHeight: geo.size.height, alignment: .leading)
                    }
                }

                Spacer(minLength: 0)
            }

            // Footer button
            footerView
        }
    }

    @ViewBuilder
    private var footerView: some View {
        VStack(spacing: 0) {
            LinearGradient(colors: [ESColor.background.opacity(0), ESColor.background], startPoint: .top, endPoint: .bottom)
                .frame(height: 26)

            VStack(spacing: 12) {
                if ob.step == 0 {
                    Button { ob.advance() } label: {
                        Text("Get started").font(ESFont.sans(16, weight: .semibold)).foregroundColor(Color.white)
                            .frame(maxWidth: .infinity).frame(height: 54)
                            .background(ESColor.ink).clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                    .buttonStyle(.plain)

                    Button { appState.enterApp() } label: {
                        Text("Skip — explore the app").font(ESFont.sans(13)).foregroundColor(ESColor.muted)
                    }
                    .buttonStyle(.plain)
                } else if ob.isStandard {
                    Button { ob.advance() } label: {
                        Text("Continue").font(ESFont.sans(16, weight: .semibold)).foregroundColor(Color.white)
                            .frame(maxWidth: .infinity).frame(height: 54)
                            .background(ESColor.ink).clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                    .buttonStyle(.plain)
                } else if ob.isResults {
                    Button { appState.enterApp() } label: {
                        HStack(spacing: 8) {
                            Text("Enter Easysthenics").font(ESFont.sans(16, weight: .bold)).foregroundColor(Color.white)
                            Image(systemName: "arrow.right").font(.system(size: 15, weight: .semibold)).foregroundColor(Color.white)
                        }
                        .frame(maxWidth: .infinity).frame(height: 54)
                        .background(ESColor.ink).clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 30)
            .background(ESColor.background)
        }
    }
}
