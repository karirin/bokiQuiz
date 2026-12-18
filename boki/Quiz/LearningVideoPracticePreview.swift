import SwiftUI

struct LearningVideoPracticeSource: Identifiable {
    var id: String { item.id }
    let item: LearningVideoItem
    let catalog: LearningVideoCatalog?
    let progress: LearningVideoProgressStore
    @MainActor var questions: [QuizQuestion] {
        LearningVideoPracticeQuestions.questions(for: item.topicID)
    }
}

/// Reuses the exercise UI for reviewed, exam-specific questions without changing quiz scores.
@MainActor
struct LearningVideoPracticePreview: View {
    let source: LearningVideoPracticeSource
    let onClose: () -> Void
    let onNextVideo: (() -> Void)?
    let onReturnToLibrary: (() -> Void)?
    @State private var session: LearningVideoPracticePreviewSession
    @State private var reviewSource: LearningVideoPracticeSource?
    @State private var showsSettings = false
    @State private var unusedSeconds = 0
    @ObservedObject private var audio = AudioManager.shared
    @Environment(\.scenePhase) private var scenePhase

    init(source: LearningVideoPracticeSource, onClose: @escaping () -> Void,
         onNextVideo: (() -> Void)? = nil, onReturnToLibrary: (() -> Void)? = nil) {
        self.source = source
        self.onClose = onClose
        self.onNextVideo = onNextVideo
        self.onReturnToLibrary = onReturnToLibrary
        _session = State(initialValue: LearningVideoPracticePreviewSession(questions: source.questions))
    }

    private var results: [QuizResult] {
        session.practiceQuestions.enumerated().map { index, question in
            let answer = session.answers[index] ?? -1
            return QuizResult(question: question.question,
                userAnswer: question.choices.indices.contains(answer) ? question.choices[answer] : "わからない",
                correctAnswer: question.choices[question.correctAnswerIndex], explanation: question.explanation,
                isCorrect: answer == question.correctAnswerIndex)
        }
    }

    var body: some View {
        Group {
            switch session.phase {
            case .question: exercise
            case .result: result
            }
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            HStack {
                Text("全問解くと正答率をこの端末に保存します").font(.caption2)
                Spacer(minLength: 4)
                Button("閉じる", action: onClose).font(.caption)
            }
            .foregroundStyle(.secondary).padding(.horizontal, 16).padding(.vertical, 4)
            .background(Color(.systemBackground))
        }
        .onAppear { LearningVideoOrientation.setLandscapeAllowed(false) }
        .fullScreenCover(item: $reviewSource) { review in
            LearningVideoWatchView(request: LearningVideoWatchRequest(items: [review.item],
                startID: review.item.id, isShort: review.item.isShort, entrySource: "video_practice",
                playSource: "practice_review", catalog: review.catalog),
                progress: review.progress, allowsPractice: false)
        }
        .confirmationDialog("確認問題", isPresented: $showsSettings, titleVisibility: .visible) {
            Button("確認問題をやめる", action: onClose)
            Button("最初から解く") { session.start() }
            Button("問題に戻る", role: .cancel) {}
        } message: {
            Text("時間制限なしで解けます。")
        }
    }

    private func submitAnswer(_ answer: Int) {
        guard scenePhase == .active, !showsSettings, session.answer(answer) else { return }
        if let correct = session.completedRoundCorrectCount {
            source.progress.recordPractice(topicID: source.item.topicID, correct: correct,
                                           total: session.practiceQuestions.count)
        }
        guard answer >= 0 else { return }
        if answer == session.question.correctAnswerIndex { audio.playCorrectSound() }
        else { audio.playUnCorrectSound() }
    }

    private var exercise: some View {
        ZStack {
            ReviewGardenBackground(isMotionEnabled: session.selected == nil && !showsSettings)
            ReviewExerciseContent(question: session.question,
                questionIndex: session.position, questionCount: session.queue.count,
                selectedAnswerIndex: session.selected, hasAnswered: session.selected != nil,
                answersDisabled: session.selected != nil || showsSettings || scenePhase != .active,
                showsTimer: false, remainingSeconds: $unusedSeconds,
                onSettings: { showsSettings = true },
                onAnswer: submitAnswer, onUnknown: { submitAnswer(-1) })
                .id(session.originalIndex)
                .accessibilityHidden(session.selected != nil)
            if let selected = session.selected {
                Color.black.opacity(0.7).ignoresSafeArea()
                if selected == -1 {
                    VStack(spacing: 0) {
                        ReviewUnansweredExplanationView(reason: .unknown, question: session.question,
                            questionIndex: session.position, questionCount: session.queue.count,
                            isLastQuestion: session.isLastQuestion, onContinue: { session.advance() })
                        reviewVideoButton
                    }
                } else {
                    ModalExplanationView(isPresented: .constant(true), selectedAnswerIndex: .constant(selected),
                        showAlert: .constant(false), audioManager: audio,
                        question: session.question.question, userAnswer: session.question.choices[selected],
                        correctAnswer: session.question.choices[session.question.correctAnswerIndex],
                        explanation: session.question.explanation,
                        currentQuizIndex: .constant(session.position), userFlag: .constant(0),
                        pauseTimer: {}, startTimer: {}, reviewQuestionCount: session.queue.count,
                        allowsHidingExplanation: false,
                        continueTitle: session.isLastQuestion ? "結果を見る" : "次の問題へ",
                        onContinue: { session.advance() },
                        onReviewVideo: reviewVideo)
                }
            }
        }
    }

    private var reviewVideoButton: some View {
        Button(action: reviewVideo) {
            Label("動画で見直す", systemImage: "play.circle")
                .padding(12).frame(maxWidth: .infinity)
                .background(Color(.systemBackground), in: RoundedRectangle(cornerRadius: 12))
        }.padding(.horizontal, 20).padding(.bottom, 12)
        .accessibilityIdentifier("videoPractice.reviewVideo")
    }

    private var result: some View {
        VStack(spacing: 0) {
            ResultNavigationBar(title: source.item.topicTitle + "の確認問題・結果", correctCount: session.correctCount,
                totalCount: session.practiceQuestions.count, onBack: returnToVideos)
            ScrollView {
                ResultReportContent(results: results, duration: 0, experience: 0, coins: 0,
                    scoreHeadline: session.correctCount == session.practiceQuestions.count ? "全問正解" : "不正解の問題を見直す",
                    showsRewards: false) { EmptyView() }
            }
        }
        .background(ResultPalette.screen.ignoresSafeArea())
        .safeAreaInset(edge: .bottom, spacing: 0) {
            ResultActionBar(secondary: onReturnToLibrary == nil ? nil : ResultBarButton(
                title: onNextVideo == nil ? "動画に戻る" : "次の動画へ",
                action: nextVideoAction),
                primary: session.incorrectIndices.isEmpty
                    ? ResultBarButton(title: "もう一度解く", action: { session.start() })
                    : ResultBarButton(title: "不正解の\(session.incorrectIndices.count)問を解き直す", action: { session.retry() }),
                onHome: returnToVideos, homeTitle: "テーマの動画に戻る")
        }
    }

    private func reviewVideo() {
        reviewSource = source
    }

    private func nextVideoAction() {
        if let onNextVideo { onNextVideo() } else { onClose() }
    }

    private func returnToVideos() {
        (onReturnToLibrary ?? onClose)()
    }
}
