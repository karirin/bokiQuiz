import SwiftUI

private struct FirstBookkeepingLessonFrameKey: PreferenceKey {
    static var defaultValue: CGRect = .zero

    static func reduce(value: inout CGRect, nextValue: () -> CGRect) {
        value = nextValue()
    }
}

enum BookkeepingLearningCourse: String, Identifiable {
    case grade3
    case grade2
    case training
    case advanced

    var id: String { rawValue }

    var title: String {
        switch self {
        case .grade3:
            return "日商簿記3級"
        case .grade2:
            return "日商簿記2級"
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
        case .training:
            return [
                BookkeepingLessonSection(
                    title: "目的から選ぶ",
                    subtitle: "級別コースの問題を重複登録せずに再利用します",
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
                    subtitle: "日商簿記2級・3級の試験範囲外を含みます",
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
    case practicalTaxFoundation
    case practicalTax
    case practicalCorporate

    var id: String { rawValue }
}

struct BookkeepingLearningView: View {
    let course: BookkeepingLearningCourse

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
            background

            VStack(spacing: 0) {
                navigationBar

                ScrollView(showsIndicators: false) {
                    LazyVStack(spacing: 24) {
                        hero

                        if course == .advanced {
                            scopeNotice
                        }

                        ForEach(course.sections) { section in
                            lessonSection(section)
                        }
                    }
                    .padding(.horizontal, 18)
                    .padding(.top, 18)
                    .padding(.bottom, 40)
                }
            }

            if course == .grade3 && tutorialNum == 3 && !learningTour.isActive {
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
        .navigationBarHidden(true)
        .onPreferenceChange(FirstBookkeepingLessonFrameKey.self) { rect in
            if rect != .zero {
                firstLessonRect = rect
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.55, dampingFraction: 0.82)) {
                didAppear = true
            }
            loadTutorialState()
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

    private var background: some View {
        ZStack {
            LinearGradient(
                colors: [Color(hex: "f8fafc"), course.colors.last?.opacity(0.08) ?? Color.white],
                startPoint: .top,
                endPoint: .bottom
            )

            GeometryReader { proxy in
                Circle()
                    .fill(course.colors[0].opacity(0.07))
                    .frame(width: 280, height: 280)
                    .offset(x: proxy.size.width - 150, y: -120)

                Circle()
                    .fill(course.colors[1].opacity(0.06))
                    .frame(width: 220, height: 220)
                    .offset(x: -110, y: proxy.size.height - 100)
            }
        }
        .ignoresSafeArea()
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

    private var hero: some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 18)
                    .fill(.white.opacity(0.18))
                    .frame(width: 62, height: 62)

                Image(systemName: course.icon)
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(.white)
            }

            VStack(alignment: .leading, spacing: 5) {
                Text(course.title)
                    .font(.system(size: 24, weight: .heavy))
                    .foregroundColor(.white)

                Text(course.subtitle)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.white.opacity(0.88))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 0)
        }
        .padding(20)
        .background(
            LinearGradient(colors: course.colors, startPoint: .topLeading, endPoint: .bottomTrailing)
        )
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .shadow(color: course.colors[0].opacity(0.24), radius: 16, y: 8)
        .opacity(didAppear ? 1 : 0)
        .offset(y: didAppear ? 0 : 18)
    }

    private var scopeNotice: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "info.circle.fill")
                .foregroundColor(Color(hex: "9f1239"))

            Text("ここには税務申告や会社法など、日商簿記2級・3級の出題範囲外の問題も含まれます。検定対策は級別コースを優先してください。")
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(Color(hex: "881337"))
        }
        .padding(15)
        .background(Color(hex: "fff1f2"))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color(hex: "fda4af").opacity(0.7), lineWidth: 1)
        )
    }

    private func lessonSection(_ section: BookkeepingLessonSection) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 3) {
                Text(section.title)
                    .font(.system(size: 19, weight: .bold))
                    .foregroundColor(Color(hex: "172033"))

                Text(section.subtitle)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.secondary)
            }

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
            audioManager.playKetteiSound()
            if isLearningTourLesson(lesson) {
                isPresentingLearningTourQuiz = learningTour.step == .category
                learningTour.advance(from: .category)
            }
            selectedQuiz = lesson.route
        } label: {
            HStack(spacing: 14) {
                ZStack {
                    RoundedRectangle(cornerRadius: 14)
                        .fill(
                            LinearGradient(
                                colors: [course.colors[0].opacity(0.14), course.colors[1].opacity(0.2)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 50, height: 50)

                    Image(systemName: lesson.icon)
                        .font(.system(size: 21, weight: .semibold))
                        .foregroundColor(course.colors[0])
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text(lesson.title)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(Color(hex: "172033"))
                        .multilineTextAlignment(.leading)

                    Text(lesson.subtitle)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.secondary)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                }

                Spacer(minLength: 8)

                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(.secondary)
            }
            .padding(14)
            .background(Color.white.opacity(0.94))
            .clipShape(RoundedRectangle(cornerRadius: 18))
            .overlay(
                RoundedRectangle(cornerRadius: 18)
                    .stroke(course.colors[0].opacity(0.08), lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.06), radius: 9, y: 4)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(lesson.title)を開く")
        .opacity(didAppear ? 1 : 0)
        .offset(y: didAppear ? 0 : 14)
        .animation(.spring(response: 0.5, dampingFraction: 0.85).delay(Double(index) * 0.035), value: didAppear)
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

    private func loadTutorialState() {
        guard course == .grade3 else { return }
        authManager.fetchUserInfo { _, _, _, _, _, tutorial in
            tutorialNum = tutorial ?? 0
        }
    }

    private func skipTutorial() {
        generateHapticFeedback()
        tutorialNum = 0
        authManager.updateTutorialNum(
            userId: authManager.currentUserId ?? "",
            tutorialNum: 0
        ) { _ in }
    }

    private func openTutorialLesson() {
        guard selectedQuiz == nil else { return }
        audioManager.playKetteiSound()
        tutorialNum = 4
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
}

#Preview("簿記2級") {
    BookkeepingLearningView(course: .grade2)
}
