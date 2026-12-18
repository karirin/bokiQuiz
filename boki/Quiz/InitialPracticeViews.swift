import SwiftUI

struct InitialPracticeQuestionView: View {
    let question: QuizQuestion
    let questionIndex: Int
    let questionCount: Int
    let selectedAnswerIndex: Int?
    var hasAnswered = false
    let answersDisabled: Bool
    var preservesDisabledAnswerAppearance = false
    let onAnswer: (Int) -> Void
    let onUnknown: () -> Void
    let onExit: () -> Void
    @State private var remainingSeconds = 0

    var body: some View {
        ReviewExerciseContent(
            question: question,
            questionIndex: questionIndex,
            questionCount: questionCount,
            selectedAnswerIndex: selectedAnswerIndex,
            hasAnswered: hasAnswered,
            answersDisabled: answersDisabled,
            preservesDisabledAnswerAppearance: preservesDisabledAnswerAppearance,
            showsTimer: false, showsStudyTools: false,
            remainingSeconds: $remainingSeconds,
            leadingButtonSymbol: "house.fill",
            leadingButtonLabel: "いったんホームへ",
            leadingButtonIdentifier: "onboarding.pausePractice",
            onSettings: onExit,
            onAnswer: onAnswer,
            onUnknown: onUnknown
        )
    }
}

struct InitialPracticeExplanationCard: View {
    let question: QuizQuestion
    let selectedAnswerIndex: Int?
    let isLastQuestion: Bool
    var isLearningTour = false
    let onContinue: () -> Void

    private var isCorrect: Bool { selectedAnswerIndex == question.correctAnswerIndex }

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Color.black.opacity(0.45).ignoresSafeArea()
                VStack(spacing: 0) {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 18) {
                            if isLearningTour {
                                RecoveryCompanion(message: "解説で、答えの理由を確かめるとよい。読み終えたら『案内を終える』を選ぶのじゃ。", isOnboarding: true)
                            }
                            Label(isCorrect ? "正解" : "解説で確認", systemImage: isCorrect ? "checkmark.circle.fill" : "lightbulb.fill")
                                .font(.title2.bold()).foregroundStyle(SlimeLoadingTheme.button)
                            Text(question.choices[question.correctAnswerIndex])
                                .font(.headline).foregroundStyle(SlimeLoadingTheme.ink)
                                .padding(16).frame(maxWidth: .infinity, alignment: .leading)
                                .background(SlimeLoadingTheme.button.opacity(0.08), in: RoundedRectangle(cornerRadius: 16))
                            Text(question.explanation)
                                .font(.system(size: 16)).foregroundStyle(SlimeLoadingTheme.ink)
                                .lineSpacing(5).fixedSize(horizontal: false, vertical: true)
                        }
                        .padding(24)
                    }
                    Button(isLearningTour ? "案内を終える" : (isLastQuestion ? "今日の学びを確認する" : "次の問題へ"), action: onContinue)
                        .buttonStyle(QuestParityLimeOnboardingButtonStyle())
                        .padding(.horizontal, 24).padding(.bottom, 24)
                        .accessibilityIdentifier("onboarding.continueExplanation")
                }
                .frame(maxWidth: 500, maxHeight: min(650, geometry.size.height - 32))
                .background(.white, in: RoundedRectangle(cornerRadius: 28))
                .padding(.horizontal, 18)
                .accessibilityAddTraits(.isModal)
            }
        }
    }
}

struct InitialPracticeCompletionView: View {
    let correctCount: Int
    let questionCount: Int
    let plan: InitialLearningPlan
    @Binding var hour: Int
    var isRequesting = false
    var canEnableNotifications = true
    var errorMessage: String? = nil
    let onEnable: () -> Void
    let onSkip: () -> Void

    @State private var conversationStep = 0
    private var conversationScene: QuestParityLimeOnboardingScene {
        if conversationStep == 0 { return correctCount == questionCount ? .perfect : .mistakes }
        if conversationStep == 1 { return plan.incorrectCount > 0 ? .tomorrowReview : .tomorrowNew }
        return .notification
    }
    var body: some View {
        QuestParityLimeOnboardingView(scene: conversationScene,
            onAdvance: conversationStep < 2 ? advanceConversation : nil) {
            if conversationStep == 0 {
                Text("\(correctCount) / \(questionCount) 問正解").font(.subheadline.bold()).foregroundStyle(SlimeLoadingTheme.button)
            } else if conversationStep == 1 {
                VStack(spacing: 8) {
                    Text(plan.nextLearningTitle).font(.headline)
                    Text(plan.nextLearningMessage).font(.footnote).foregroundStyle(SlimeLoadingTheme.subInk)
                }.padding(16).frame(maxWidth: .infinity)
                    .background(.white.opacity(0.8), in: RoundedRectangle(cornerRadius: 18))
            }
        } actions: {
            if conversationStep == 2 { reminderControls }
            else {
                Button("次へ", action: advanceConversation).buttonStyle(QuestParityLimeOnboardingButtonStyle())
                    .accessibilityIdentifier("onboarding.next")
                Button("案内をスキップ", action: onSkip).font(.subheadline.weight(.semibold))
                    .foregroundStyle(SlimeLoadingTheme.subInk)
                    .frame(maxWidth: .infinity, minHeight: 44).accessibilityIdentifier("onboarding.skipResultGuide")
            }
        }
    }
    private func advanceConversation() {
        guard !isRequesting, conversationStep < 2 else { return }
        UIImpactFeedbackGenerator(style: .medium).impactOccurred(); conversationStep += 1
    }


    private var celebration: some View {
        VStack(spacing: 10) {
            Label("DAY 1 · 今日の学習は完了", systemImage: "checkmark.circle.fill")
                .font(.caption.bold())
                .foregroundStyle(SlimeLoadingTheme.button)
            Image("ReviewSageDentakun")
                .resizable().scaledToFit().frame(width: 88, height: 88)
                .accessibilityHidden(true)
            Text("\(questionCount)問、やりきりました。")
                .font(.title2.bold()).foregroundStyle(SlimeLoadingTheme.ink)
            Text("はじめの一歩、おつかれさまでした。")
                .font(.subheadline).foregroundStyle(SlimeLoadingTheme.subInk)
            HStack(spacing: 6) {
                ForEach(0..<questionCount, id: \.self) { index in
                    let isCorrect = index < correctCount
                    Image(systemName: isCorrect ? "checkmark" : "arrow.counterclockwise")
                        .font(.caption.bold())
                        .foregroundStyle(isCorrect ? SlimeLoadingTheme.button : Color(hex: "8E601D"))
                        .frame(width: 24, height: 24)
                        .background((isCorrect ? SlimeLoadingTheme.button : Color.orange).opacity(0.12), in: Circle())
                        .accessibilityHidden(true)
                }
                Text("\(correctCount) / \(questionCount) 問正解")
                    .font(.caption).foregroundStyle(SlimeLoadingTheme.subInk)
            }
        }
        .multilineTextAlignment(.center)
    }

    private var nextDayCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Label("DAY 2 · 明日のあなたへ", systemImage: "sun.max")
                .font(.caption.bold()).foregroundStyle(SlimeLoadingTheme.button)
            Text(plan.nextLearningTitle).font(.headline).foregroundStyle(SlimeLoadingTheme.ink)
            if plan.incorrectCount > 0 {
                Text("復習 \(plan.incorrectCount)問")
                    .font(.caption.bold()).foregroundStyle(SlimeLoadingTheme.button)
                    .padding(.horizontal, 8).padding(.vertical, 4)
                    .background(SlimeLoadingTheme.button.opacity(0.08), in: RoundedRectangle(cornerRadius: 6))
                if let topics = plan.incorrectTopics, !topics.isEmpty {
                    Text(topics.joined(separator: "・"))
                        .font(.subheadline).foregroundStyle(SlimeLoadingTheme.ink)
                }
            }
            Text(plan.nextLearningMessage)
                .font(.subheadline).foregroundStyle(SlimeLoadingTheme.subInk)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .background(.white, in: RoundedRectangle(cornerRadius: 22))
    }

    private var reminderControls: some View {
        VStack(spacing: 8) {
            if canEnableNotifications {
                HStack {
                    Label("お知らせする時間", systemImage: "clock")
                        .font(.subheadline).foregroundStyle(SlimeLoadingTheme.ink)
                    Spacer()
                    Picker("お知らせする時間", selection: $hour) {
                        ForEach(6...23, id: \.self) { value in
                            Text(String(format: "%02d:00", value)).tag(value)
                        }
                    }
                    .pickerStyle(.menu)
                    .accessibilityIdentifier("onboarding.reminderHour")
                }
                Button(action: onEnable) {
                    Label(isRequesting ? "設定しています…" : "明日の\(String(format: "%02d:00", hour))にお知らせ",
                          systemImage: "bell")
                }
                .buttonStyle(QuestParityLimeOnboardingButtonStyle())
                .accessibilityIdentifier("onboarding.allowReminder")
            }
            if let errorMessage {
                Text(errorMessage).font(.footnote).foregroundStyle(.red)
            } else if !canEnableNotifications {
                Text("通知はオフです。iPhoneの設定で許可できます。")
                    .font(.footnote).foregroundStyle(SlimeLoadingTheme.subInk)
            }
            Button(canEnableNotifications ? "通知なしで終える" : "ホームへ", action: onSkip)
                .font(.subheadline.weight(.semibold)).foregroundStyle(SlimeLoadingTheme.subInk)
                .frame(maxWidth: .infinity, minHeight: 44)
                .accessibilityIdentifier("onboarding.finishPractice")
            if canEnableNotifications {
                Text("明日1回のお知らせです。")
                    .font(.caption).foregroundStyle(SlimeLoadingTheme.subInk)
            }
        }
        .disabled(isRequesting)
    }
}

struct InitialReminderConfirmationView: View {
    let plan: InitialLearningPlan
    let hour: Int
    let onHome: () -> Void

    var body: some View {
        QuestParityLimeOnboardingView(scene: .reminderSaved, hour: hour, onAdvance: onHome) {
            Text(plan.nextLearningTitle).font(.headline)
        } actions: {
            Button("次へ", action: onHome).buttonStyle(QuestParityLimeOnboardingButtonStyle())
                .accessibilityIdentifier("onboarding.finishReminder")
        }
    }

}

struct FirstLearningButtonStyle: ButtonStyle {
    var fill: Color? = nil

    func makeBody(configuration: Configuration) -> some View {
        configuration.label.font(.system(size: 16, weight: .bold)).foregroundStyle(.white)
            .frame(maxWidth: .infinity, minHeight: 54)
            .padding(.horizontal, 12)
            .background(LinearGradient(colors: fill.map { [$0, $0] } ?? [Color(hex: "477BE8"), Color(hex: "6B69CE")], startPoint: .leading, endPoint: .trailing), in: RoundedRectangle(cornerRadius: 17))
            .opacity(configuration.isPressed ? 0.8 : 1)
    }
}
