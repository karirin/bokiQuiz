import SwiftUI

private struct FirstBookkeepingLessonFrameKey: PreferenceKey {
    static var defaultValue: CGRect = .zero

    static func reduce(value: inout CGRect, nextValue: () -> CGRect) {
        value = nextValue()
    }
}

enum BookkeepingLearningCourse: String, CaseIterable, Identifiable {
    case grade3
    case grade2
    case grade1
    case training
    case advanced

    var id: String { rawValue }

    var title: String {
        switch self {
        case .grade3:
            return "日商簿記3級"
        case .grade2:
            return "日商簿記2級"
        case .grade1:
            return "日商簿記1級"
        case .training:
            return "目的別トレーニング"
        case .advanced:
            return "発展・実務学習"
        }
    }

    var subtitle: String {
        switch self {
        case .grade3:
            return "商業簿記の基礎を順番に学ぶ"
        case .grade2:
            return "商業簿記と工業簿記を分けて学ぶ"
        case .grade1:
            return "商業簿記・会計学・工業簿記・原価計算を学ぶ"
        case .training:
            return "仕訳・帳簿・決算・原価計算を集中演習"
        case .advanced:
            return "税務や会社法など、検定範囲外を含む実務知識"
        }
    }

    var icon: String {
        switch self {
        case .grade3:
            return "3.circle.fill"
        case .grade2:
            return "2.circle.fill"
        case .grade1:
            return "1.circle.fill"
        case .training:
            return "scope"
        case .advanced:
            return "briefcase.fill"
        }
    }

    var colors: [Color] {
        switch self {
        case .grade3:
            return [Color(hex: "0f766e"), Color(hex: "22c55e")]
        case .grade2:
            return [Color(hex: "075985"), Color(hex: "0ea5e9")]
        case .grade1:
            return [Color(hex: "6d28d9"), Color(hex: "a78bfa")]
        case .training:
            return [Color(hex: "9a3412"), Color(hex: "f59e0b")]
        case .advanced:
            return [Color(hex: "7f1d1d"), Color(hex: "e11d48")]
        }
    }

    fileprivate var sections: [BookkeepingLessonSection] {
        switch self {
        case .grade3:
            return [
                BookkeepingLessonSection(
                    title: "基礎から仕訳",
                    subtitle: "簿記の仕組みと日々の取引",
                    lessons: [
                        .init(route: .grade3Foundation, title: "簿記の基本", subtitle: "資産・負債・収益・費用と仕訳のルール", icon: "building.columns.fill", questionCount: 193),
                        .init(route: .grade3Journal, title: "仕訳 基礎", subtitle: "現金・商品売買・債権債務の仕訳", icon: "arrow.left.arrow.right", questionCount: 162)
                    ]
                ),
                BookkeepingLessonSection(
                    title: "帳簿から決算",
                    subtitle: "記帳から財務諸表まで",
                    lessons: [
                        .init(route: .grade3Books, title: "帳簿・伝票", subtitle: "仕訳帳、総勘定元帳、補助簿、伝票", icon: "books.vertical.fill", questionCount: 251),
                        .init(route: .grade3BooksPractice, title: "帳簿・伝票 演習", subtitle: "帳簿組織を問題で確認", icon: "doc.text.fill", questionCount: 150),
                        .init(route: .grade3Closing, title: "決算・財務諸表", subtitle: "決算整理と貸借対照表・損益計算書", icon: "chart.bar.doc.horizontal.fill", questionCount: 160),
                        .init(route: .grade3ClosingPractice, title: "決算・財務諸表 演習", subtitle: "決算整理・試算表・精算表・財務諸表", icon: "checklist", questionCount: 307)
                    ]
                )
            ]
        case .grade2:
            return [
                BookkeepingLessonSection(
                    title: "商業簿記",
                    subtitle: "企業外部との取引と決算",
                    lessons: [
                        .init(route: .grade2CommercialJournal, title: "仕訳・取引処理", subtitle: "2級商業簿記の仕訳", icon: "arrow.left.arrow.right", questionCount: 197),
                        .init(route: .grade2CommercialJournalPractice, title: "仕訳 応用演習", subtitle: "取引の判断と勘定科目", icon: "square.and.pencil", questionCount: 190),
                        .init(route: .grade2CommercialAssets, title: "資産・負債・外貨", subtitle: "有価証券・固定資産・リース・引当金・外貨", icon: "banknote.fill", questionCount: 208),
                        .init(route: .grade2CommercialConsolidation, title: "本支店・連結会計", subtitle: "本支店会計と連結財務諸表", icon: "building.2.crop.circle.fill", questionCount: 248),
                        .init(route: .grade2CommercialBooks, title: "帳簿・伝票", subtitle: "帳簿組織と伝票会計", icon: "books.vertical.fill", questionCount: 168),
                        .init(route: .grade2CommercialBooksPractice, title: "帳簿・伝票 応用演習", subtitle: "補助簿と帳簿管理", icon: "doc.on.doc.fill", questionCount: 169),
                        .init(route: .grade2CommercialClosing, title: "決算・財務諸表", subtitle: "決算整理と財務諸表の表示", icon: "chart.bar.doc.horizontal.fill", questionCount: 186),
                        .init(route: .grade2CommercialComprehensive, title: "商業簿記 総合", subtitle: "仕訳から決算までの総合確認", icon: "rectangle.stack.fill", questionCount: 158)
                    ]
                ),
                BookkeepingLessonSection(
                    title: "工業簿記・原価計算",
                    subtitle: "製造業内部の原価を計算する",
                    lessons: [
                        .init(route: .grade2CostFoundation, title: "標準原価・CVP分析", subtitle: "標準原価・差異分析・損益分岐点", icon: "function", questionCount: 268),
                        .init(route: .grade2CostManagement, title: "原価管理・予算分析", subtitle: "直接費・間接費と予算差異", icon: "chart.line.uptrend.xyaxis", questionCount: 173),
                        .init(route: .grade2CostOverhead, title: "製造間接費・原価計算", subtitle: "費目別計算・予定配賦と原価計算", icon: "gearshape.2.fill", questionCount: 423),
                        .init(route: .grade2CostDirect, title: "直接・部門別原価計算", subtitle: "直接原価計算と部門別計算", icon: "square.3.layers.3d", questionCount: 167)
                    ]
                )
            ]
        case .grade1:
            return [
                BookkeepingLessonSection(
                    title: "商業簿記・会計学",
                    subtitle: "企業の取引と財務報告",
                    lessons: [
                        .init(route: .grade1Commercial, title: "商業簿記", subtitle: "連結会計・持分法・税効果会計", icon: "building.2.fill", questionCount: grade1CommercialQuestions.count),
                        .init(route: .grade1Accounting, title: "会計学", subtitle: "収益認識・減損・退職給付", icon: "book.closed.fill", questionCount: grade1AccountingQuestions.count)
                    ]
                ),
                BookkeepingLessonSection(
                    title: "工業簿記・原価計算",
                    subtitle: "製造原価の計算と経営判断",
                    lessons: [
                        .init(route: .grade1Industrial, title: "工業簿記", subtitle: "部門別計算・連産品・標準原価差異", icon: "gearshape.2.fill", questionCount: grade1IndustrialQuestions.count),
                        .init(route: .grade1Cost, title: "原価計算", subtitle: "予算管理・意思決定・設備投資", icon: "chart.line.uptrend.xyaxis", questionCount: grade1CostQuestions.count)
                    ]
                )
            ]
        case .training:
            return [
                BookkeepingLessonSection(
                    title: "目的から選ぶ",
                    subtitle: "練習したい分野を選べます",
                    lessons: [
                        .init(route: .grade3Journal, title: "3級 仕訳特訓", subtitle: "基本取引の仕訳を集中演習", icon: "bolt.fill", questionCount: 162),
                        .init(route: .grade2CommercialJournal, title: "2級 商業仕訳特訓", subtitle: "2級商業簿記の仕訳を集中演習", icon: "bolt.circle.fill", questionCount: 197),
                        .init(route: .grade3Books, title: "帳簿・伝票特訓", subtitle: "帳簿の役割と記帳方法", icon: "books.vertical.fill", questionCount: 251),
                        .init(route: .grade3Closing, title: "決算特訓", subtitle: "決算整理と財務諸表", icon: "calendar.badge.clock", questionCount: 160),
                        .init(route: .grade2CostOverhead, title: "原価計算特訓", subtitle: "工業簿記の計算と考え方", icon: "sum", questionCount: 423)
                    ]
                )
            ]
        case .advanced:
            return [
                BookkeepingLessonSection(
                    title: "税務・会社実務",
                    subtitle: "日商簿記の試験範囲外を含みます",
                    lessons: [
                        .init(route: .practicalTaxFoundation, title: "税務・会社法 基礎", subtitle: "法人税と会社制度の基礎知識", icon: "building.2.fill", questionCount: 250),
                        .init(route: .practicalTax, title: "税務実務", subtitle: "所得税・法人税・消費税", icon: "percent", questionCount: 169),
                        .init(route: .practicalCorporate, title: "法人税・会社法 演習", subtitle: "法人税務と会社運営の知識", icon: "briefcase.fill", questionCount: 290)
                    ]
                )
            ]
        }
    }
}

fileprivate struct BookkeepingLessonSection: Identifiable {
    let title: String
    let subtitle: String
    let lessons: [BookkeepingLesson]

    var id: String { title }
}

fileprivate struct BookkeepingLesson: Identifiable {
    let route: BookkeepingQuizRoute
    let title: String
    let subtitle: String
    let icon: String
    let questionCount: Int

    var id: String { route.rawValue }
}

fileprivate enum BookkeepingQuizRoute: String, Identifiable {
    case grade3Foundation
    case grade3Journal
    case grade3Books
    case grade3BooksPractice
    case grade3Closing
    case grade3ClosingPractice
    case grade2CommercialJournal
    case grade2CommercialJournalPractice
    case grade2CommercialAssets
    case grade2CommercialConsolidation
    case grade2CommercialBooks
    case grade2CommercialBooksPractice
    case grade2CommercialClosing
    case grade2CommercialComprehensive
    case grade2CostFoundation
    case grade2CostManagement
    case grade2CostOverhead
    case grade2CostDirect
    case grade1Commercial
    case grade1Accounting
    case grade1Industrial
    case grade1Cost
    case practicalTaxFoundation
    case practicalTax
    case practicalCorporate

    var id: String { rawValue }
}

struct BookkeepingLearningView: View {
    let course: BookkeepingLearningCourse
    var onOpenReview: (() -> Void)? = nil
    var onOpenWeakness: (() -> Void)? = nil
    var tutorialStep: Binding<Int>? = nil
    var isActive = true
    private var isEmbedded: Bool { onOpenWeakness != nil }
    @EnvironmentObject private var connectivity: ConnectivityMonitor
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.colorScheme) private var colorScheme
    @StateObject private var accuracy = LearningModeAccuracyStore()

    @Environment(\.presentationMode) private var presentationMode
    @ObservedObject private var audioManager = AudioManager.shared
    @ObservedObject private var authManager = AuthManager.shared
    @State private var selectedQuiz: BookkeepingQuizRoute?
    @State private var didAppear = false
    @State private var tutorialNum = 0
    @State private var firstLessonRect: CGRect = .zero
    @State private var isPresentingLearningTourQuiz = false
    @ObservedObject private var learningTour = InitialLearningTour.shared

    var body: some View {
        ZStack {
            if !isEmbedded { LearningModeGlassBackground() }

            VStack(spacing: 0) {
                if !isEmbedded { navigationBar }

                ScrollView(showsIndicators: false) {
                    LazyVStack(spacing: 16) {
                        if let onOpenReview, let onOpenWeakness {
                            BookkeepingReviewActions(
                                reviewSubtitle: "全コースの問題", reviewEnabled: true,
                                reviewIdentifier: "learning.bookkeeping.review",
                                onReview: onOpenReview, onWeakness: onOpenWeakness
                            )
                        }

                        ForEach(course.sections) { section in
                            lessonSection(section)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 12)
                    .padding(.bottom, isEmbedded ? 130 : 40)
                }
            }

            if course == .grade3 && (tutorialStep?.wrappedValue ?? tutorialNum) == 3 && !learningTour.isActive && !firstLessonRect.isEmpty {
                TutorialSpotlight(
                    spotlight: firstLessonRect,
                    cornerRadius: 18,
                    step: 3,
                    icon: "hand.tap.fill",
                    title: "「簿記の基本」をタップ",
                    message: "資産・負債など、簿記の基本から始めましょう",
                    accent: course.colors,
                    placement: .below,
                    onSkip: skipTutorial,
                    onAdvance: openTutorialLesson
                )
            }
        }
        .background {
            if !isEmbedded {
                Color.clear.interactiveSwipeBackEnabled(tutorialNum == 0, onBack: { presentationMode.wrappedValue.dismiss() })
            }
        }
        .onPreferenceChange(FirstBookkeepingLessonFrameKey.self) { rect in
            if rect != .zero {
                firstLessonRect = rect
            }
        }
        .onAppear {
            withAnimation(reduceMotion ? nil : .spring(response: 0.55, dampingFraction: 0.82)) {
                didAppear = true
            }
            if !isEmbedded { loadTutorialState() }
        }
        .task(id: "\(authManager.currentUserId ?? "")-\(connectivity.isConnected)-\(selectedQuiz?.rawValue ?? "")-\(isActive)") {
            await accuracy.refresh(userID: authManager.currentUserId, isConnected: connectivity.isConnected, isShowingQuiz: selectedQuiz != nil || !isActive)
        }
        .fullScreenCover(item: $selectedQuiz, onDismiss: finishGuidedQuizDismissal) { route in
            quizDestination(for: route, isPresenting: quizPresentationBinding)
        }
        .learningTourOverlay(step: .category, target: .category)
    }

    /// 操作の案内では、3級の「仕訳 基礎」から1問だけ解く。
    private func isLearningTourLesson(_ lesson: BookkeepingLesson) -> Bool {
        course == .grade3 && lesson.route == .grade3Journal
    }

    private func finishGuidedQuizDismissal() {
        guard isPresentingLearningTourQuiz else { return }
        isPresentingLearningTourQuiz = false
        if learningTour.pendingExit != nil { learningTour.finish() }
        if learningTour.isActive {
            learningTour.revisit(.category)
        } else if learningTour.exit == .continueLearning {
            selectedQuiz = .grade3Journal
        }
    }

    private var navigationBar: some View {
        HStack {
            Button {
                audioManager.playCancelSound()
                presentationMode.wrappedValue.dismiss()
            } label: {
                Label("戻る", systemImage: "chevron.left")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(course.colors[0])
            }
            .buttonStyle(.plain)

            Spacer()

            Text(course.title)
                .font(.system(size: 17, weight: .bold))
                .lineLimit(1)

            Spacer()

            Color.clear
                .frame(width: 58, height: 1)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(.ultraThinMaterial)
    }

    private func lessonSection(_ section: BookkeepingLessonSection) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 10) {
                RoundedRectangle(cornerRadius: 2)
                    .fill(course.gradient)
                    .frame(width: 4, height: 20)
                Text(section.title)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.secondary)
                Spacer()
            }
            Text(section.subtitle)
                .font(.caption)
                .foregroundStyle(.secondary)

            ForEach(Array(section.lessons.enumerated()), id: \.element.id) { index, lesson in
                lessonButton(lesson, index: index)
            }
        }
    }

    @ViewBuilder
    private func lessonButton(_ lesson: BookkeepingLesson, index: Int) -> some View {
        if isLearningTourLesson(lesson) {
            lessonButtonBase(lesson, index: index)
                .learningTourTarget(.category)
                .accessibilityIdentifier("learningTour.selectJournal")
        } else {
            lessonButtonBase(lesson, index: index)
        }
    }

    private func lessonButtonBase(_ lesson: BookkeepingLesson, index: Int) -> some View {
        Button {
            generateHapticFeedback()
            audioManager.playKetteiSound()
            if isLearningTourLesson(lesson) {
                isPresentingLearningTourQuiz = learningTour.step == .category
                learningTour.advance(from: .category)
            }
            selectedQuiz = lesson.route
        } label: {
            LearningModeGlassCard(
                title: lesson.title, subtitle: lesson.subtitle,
                count: accuracy.count(for: lesson.route.quizLevel, userID: authManager.currentUserId),
                status: accuracy.status(userID: authManager.currentUserId, isConnected: connectivity.isConnected),
                accuracyTitle: lesson.route.accuracyTitle,
                showsPreviousAccuracy: accuracy.showsPreviousAccuracy(userID: authManager.currentUserId, isConnected: connectivity.isConnected),
                icon: lesson.icon, isCompact: true, gradient: lessonGradient(at: index)
            )
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("learning.bookkeeping.\(lesson.route.rawValue)")
        .opacity(didAppear ? 1 : 0)
        .offset(y: didAppear ? 0 : 14)
        .animation(reduceMotion ? nil : .spring(response: 0.5, dampingFraction: 0.85).delay(Double(index) * 0.035), value: didAppear)
        .background {
            if course == .grade3 && lesson.route == .grade3Foundation {
                GeometryReader { geometry in
                    Color.clear.preference(
                        key: FirstBookkeepingLessonFrameKey.self,
                        value: geometry.frame(in: .global)
                    )
                }
            }
        }
    }

    private func lessonGradient(at index: Int) -> LinearGradient {
        switch index % 4 {
        case 0: return QuizColors.itPassport
        case 1: return QuizColors.basicInfo
        case 2: return QuizColors.strategy
        default: return QuizColors.appliedInfo
        }
    }

    private func loadTutorialState() {
        guard course == .grade3 else { return }
        authManager.fetchUserInfo { _, _, _, _, _, tutorial in
            tutorialNum = tutorial ?? 0
        }
    }

    private func skipTutorial() {
        generateHapticFeedback()
        tutorialNum = 0
        tutorialStep?.wrappedValue = 0
        authManager.updateTutorialNum(
            userId: authManager.currentUserId ?? "",
            tutorialNum: 0
        ) { _ in }
    }

    private func openTutorialLesson() {
        guard selectedQuiz == nil else { return }
        audioManager.playKetteiSound()
        tutorialNum = 4
        tutorialStep?.wrappedValue = 4
        authManager.updateTutorialNum(
            userId: authManager.currentUserId ?? "",
            tutorialNum: 4
        ) { _ in
            DispatchQueue.main.async {
                selectedQuiz = .grade3Foundation
            }
        }
    }

    private var quizPresentationBinding: Binding<Bool> {
        Binding(
            get: { selectedQuiz != nil },
            set: { isPresented in
                if !isPresented {
                    selectedQuiz = nil
                }
            }
        )
    }

    @ViewBuilder
    private func quizDestination(for route: BookkeepingQuizRoute, isPresenting: Binding<Bool>) -> some View {
        switch route {
        case .grade3Foundation:
            QuizSystemKikakuListView(isPresenting: isPresenting)
        case .grade3Journal:
            QuizITBasicList(isPresenting: isPresenting, isLearningTour: isPresentingLearningTourQuiz)
        case .grade3Books:
            QuizITStrategyListView(isPresenting: isPresenting)
        case .grade3BooksPractice:
            QuizSystemKaihatuListView(isPresenting: isPresenting)
        case .grade3Closing:
            QuizITTechnologyListView(isPresenting: isPresenting)
        case .grade3ClosingPractice:
            QuizSystemSekkeiListView(isPresenting: isPresenting)
        case .grade2CommercialJournal:
            QuizInfoBasicListView(isPresenting: isPresenting)
        case .grade2CommercialJournalPractice:
            QuizAppliedBasicListView(isPresenting: isPresenting)
        case .grade2CommercialAssets:
            QuizGrade2CommercialAssetsListView(isPresenting: isPresenting)
        case .grade2CommercialConsolidation:
            QuizGrade2CommercialConsolidationListView(isPresenting: isPresenting)
        case .grade2CommercialBooks:
            QuizInfoStrategyListView(isPresenting: isPresenting)
        case .grade2CommercialBooksPractice:
            QuizAppliedStrategyListView(isPresenting: isPresenting)
        case .grade2CommercialClosing:
            QuizInfoTechnologyListView(isPresenting: isPresenting)
        case .grade2CommercialComprehensive:
            QuizAppliedTechnologyListView(isPresenting: isPresenting)
        case .grade2CostFoundation:
            QuizITManagementListView(isPresenting: isPresenting)
        case .grade2CostManagement:
            QuizInfoManagementListView(isPresenting: isPresenting)
        case .grade2CostOverhead:
            QuizAppliedManagementListView(isPresenting: isPresenting)
        case .grade2CostDirect:
            QuizSystemUnyouHoshuListView(isPresenting: isPresenting)
        case .grade1Commercial:
            Grade1QuizView(questions: grade1CommercialQuestions, level: route.quizLevel, isPresenting: isPresenting)
        case .grade1Accounting:
            Grade1QuizView(questions: grade1AccountingQuestions, level: route.quizLevel, isPresenting: isPresenting)
        case .grade1Industrial:
            Grade1QuizView(questions: grade1IndustrialQuestions, level: route.quizLevel, isPresenting: isPresenting)
        case .grade1Cost:
            Grade1QuizView(questions: grade1CostQuestions, level: route.quizLevel, isPresenting: isPresenting)
        case .practicalTaxFoundation:
            QuizAppliedZeimuListView(isPresenting: isPresenting)
        case .practicalTax:
            QuizInfoZeimuListView(isPresenting: isPresenting)
        case .practicalCorporate:
            QuizSystemZeimuListView(isPresenting: isPresenting)
        }
    }
}

#Preview("簿記3級") {
    BookkeepingLearningView(course: .grade3)
        .environmentObject(ConnectivityMonitor.shared)
}

#Preview("簿記1級") {
    BookkeepingLearningView(course: .grade1)
        .environmentObject(ConnectivityMonitor.shared)
}

#Preview("簿記2級") {
    BookkeepingLearningView(course: .grade2)
        .environmentObject(ConnectivityMonitor.shared)
}

struct BookkeepingCourseTabs: View {
    let selection: BookkeepingLearningCourse
    let onSelect: (BookkeepingLearningCourse) -> Void
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        ScrollViewReader { scroll in
            ScrollView(.horizontal, showsIndicators: false) {
                tabs
                    .padding(.horizontal, 1)
                    .padding(.vertical, 5)
            }
            .onAppear { scroll.scrollTo(selection, anchor: .center) }
            .onChange(of: selection) { qualification in
                withAnimation(reduceMotion ? nil : .easeInOut(duration: 0.2)) {
                    scroll.scrollTo(qualification, anchor: .center)
                }
            }
        }
    }

    private var tabs: some View {
        HStack(spacing: 8) {
            ForEach(BookkeepingLearningCourse.allCases, id: \.self) { qualification in
                if qualification == .grade3 {
                    tab(qualification)
                        .learningTourTarget(.qualification)
                        .accessibilityIdentifier("learningTour.selectGrade3")
                        .background {
                            GeometryReader { geometry in
                                Color.clear.preference(
                                    key: ManagerListPositionKey.self,
                                    value: geometry.frame(in: .global)
                                )
                            }
                        }
                } else {
                    tab(qualification)
                        .accessibilityIdentifier("learning.mode.\(qualification.rawValue)")
                }
            }
        }
    }

    private func tab(_ qualification: BookkeepingLearningCourse) -> some View {
        let isSelected = selection == qualification
        return Button {
            onSelect(qualification)
        } label: {
            Text(qualification.tabTitle)
                .font(.footnote.weight(isSelected ? .bold : .semibold))
                .fixedSize(horizontal: true, vertical: true)
                .foregroundStyle(isSelected ? qualification.foreground(for: colorScheme) : Color.secondary)
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .frame(minHeight: 44)
                .learningModeGlassSurface(gradient: qualification.gradient, cornerRadius: 24)
                .overlay {
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .strokeBorder(qualification.foreground(for: colorScheme).opacity(isSelected ? 0.55 : 0), lineWidth: 1)
                }
                .contentShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(qualification.title)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
        .id(qualification)
    }
}

struct BookkeepingReviewActions: View {
    let reviewSubtitle: String
    let reviewEnabled: Bool
    let reviewIdentifier: String
    let onReview: () -> Void
    let onWeakness: () -> Void
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @Environment(\.colorScheme) private var colorScheme
    @ScaledMetric(relativeTo: .subheadline) private var buttonHeight = 64.0

    var body: some View {
        let layout = dynamicTypeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(spacing: 8))
            : AnyLayout(HStackLayout(spacing: 8))

        layout {
            actionButton(
                title: "復習問題", subtitle: reviewSubtitle,
                icon: "arrow.counterclockwise", tint: Color(hex: colorScheme == .dark ? "ffb9da" : "8f3e69"),
                gradient: QuizColors.review, action: onReview
            )
            .disabled(!reviewEnabled)
            .opacity(reviewEnabled ? 1 : 0.65)
            .accessibilityIdentifier(reviewIdentifier)

            actionButton(
                title: "苦手克服", subtitle: "全コースのテーマ",
                icon: "scope", tint: BookkeepingLearningCourse.grade2.foreground(for: colorScheme),
                gradient: QuizColors.basicInfo, action: onWeakness
            )
            .accessibilityIdentifier("learning.mode.weakness")
        }
    }

    private func actionButton(
        title: String, subtitle: String, icon: String, tint: Color, gradient: LinearGradient,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            HStack(spacing: 7) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(tint)
                    .frame(width: 26, height: 26)
                    .background(gradient.opacity(0.16), in: Circle())
                    .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.subheadline.bold())
                        .foregroundStyle(.primary)
                    Text(subtitle)
                        .font(.caption2.weight(.medium))
                        .foregroundStyle(.secondary)
                }
                .lineLimit(dynamicTypeSize.isAccessibilitySize ? nil : 1)
                .minimumScaleFactor(0.8)
                .frame(maxWidth: .infinity, alignment: .leading)

                Image(systemName: "chevron.right")
                    .font(.system(size: 9, weight: .semibold))
                    .foregroundStyle(.secondary)
                    .accessibilityHidden(true)
            }
            .padding(.horizontal, 8)
            .frame(maxWidth: .infinity)
            .frame(height: buttonHeight)
            .learningModeGlassSurface(gradient: gradient, cornerRadius: 16)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(title)
        .accessibilityValue(subtitle)
    }
}


extension BookkeepingLearningCourse {
    var tabTitle: String {
        switch self {
        case .grade3: return "簿記3級"
        case .grade2: return "簿記2級"
        case .grade1: return "簿記1級"
        case .training: return "目的別"
        case .advanced: return "発展・実務"
        }
    }

    var gradient: LinearGradient {
        LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing)
    }

    func foreground(for scheme: ColorScheme) -> Color {
        scheme == .dark ? colors[1] : colors[0]
    }
}

private extension BookkeepingQuizRoute {
    var accuracyTitle: String {
        switch self {
        case .grade2CommercialJournal, .grade2CommercialAssets, .grade2CommercialConsolidation:
            return "仕訳・資産・連結の正答率"
        default: return "正答率"
        }
    }

    var quizLevel: QuizLevel {
        switch self {
        case .grade3Foundation: return .kikaku
        case .grade3Journal: return .itBasic
        case .grade3Books: return .itStrategy
        case .grade3BooksPractice: return .kaihatu
        case .grade3Closing: return .itTechnology
        case .grade3ClosingPractice: return .sekkei
        case .grade2CommercialJournal, .grade2CommercialAssets, .grade2CommercialConsolidation: return .infoBasic
        case .grade2CommercialJournalPractice: return .appliedBasic
        case .grade2CommercialBooks: return .infoStrategy
        case .grade2CommercialBooksPractice: return .appliedStrategy
        case .grade2CommercialClosing: return .infoTechnology
        case .grade2CommercialComprehensive: return .appliedTechnology
        case .grade2CostFoundation: return .itManagement
        case .grade2CostManagement: return .infoManagement
        case .grade2CostOverhead: return .appliedManagement
        case .grade2CostDirect: return .unyouhoshu
        case .grade1Commercial: return .grade1Commercial
        case .grade1Accounting: return .grade1Accounting
        case .grade1Industrial: return .grade1Industrial
        case .grade1Cost: return .grade1Cost
        case .practicalTaxFoundation: return .appliedZeimu
        case .practicalTax: return .infoZeimu
        case .practicalCorporate: return .zeimu
        }
    }
}
