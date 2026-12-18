"""Run the shipped settlement, battle lifecycle, and bookkeeping revision policies offline."""
from pathlib import Path
import subprocess
import tempfile
ROOT = Path(__file__).resolve().parents[1]

def declaration(source, signature):
    start = source.index(signature)
    end = source.index('{', start) + 1
    depth = 1
    while depth:
        depth += (source[end] == '{') - (source[end] == '}')
        end += 1
    return source[start:end]

story_route = (ROOT / 'Story/StoryView.swift').read_text()
assert 'StoryUserQuizListView(' not in story_route
assert 'StoryITListView(' not in story_route
assert 'StoryInfoListView(' not in story_route
assert 'StoryAppliedListView(' not in story_route
assert story_route.count('BookkeepingDungeonBattleEntry(') == 2

with tempfile.TemporaryDirectory(prefix='boki-dungeon-parity-') as directory:
    scratch = Path(directory)
    cases = {
        'settlement': ['Tests/DungeonBattlePolicyTests.swift', 'Quiz/DungeonBattlePolicy.swift'],
        'bank-routing': ['Tests/BookkeepingDungeonBankTests.swift', 'Quiz/BookkeepingDungeonSource.swift',
                         'Quiz/ReviewQuestionContent.swift', 'Quiz/QuizQuestion.swift'],
        'revisions': ['Tests/BookkeepingRevisionMigrationTests.swift', 'Quiz/BookkeepingQuestionRevisions.swift',
                      'Quiz/ReviewQuestionContent.swift', 'Quiz/QuizQuestion.swift',
                      'Quiz/DailyReviewStore.swift', 'Quiz/DailyQuickQuizStore.swift'],
    }
    for name, files in cases.items():
        binary = scratch / name
        subprocess.run(['xcrun', 'swiftc', *[str(ROOT / f) for f in files], '-o', str(binary)], check=True)
        subprocess.run([str(binary)], check=True)
    harness = '''import Foundation
    enum ScenePhase { case active, inactive, background }
    class Auth { var currentUserId: String? = "owner" }
    '''
    for name in ['StoryQuizView', 'StoryUserQuizView']:
        source = (ROOT / ('Quiz/' + name + '.swift')).read_text()
        gate = declaration(source, 'private var canRunQuestionTimer:') + '\n' + declaration(source, 'private var canRunCountdown:')
        harness += 'class ' + name + '''Harness {
        var isBattleVisible = true, isBattleReady = true, isPresenting = true
        var scenePhase = ScenePhase.active
        var learningSessionUserID: String? = "owner"
        let authManager = Auth()
        var showCompletionMessage = false, navigateToQuizResultView = false, hasAnswered = false
        var showCountdown = false, showExplanationModal = false, showHomeModal = false
        var questionFullTextPresented = false
        var showSubFlag = false, showModal = false, showAlert = false
        var tutorialNum = 0
        ''' + gate.replace('private var', 'var') + '\n}\n'
    harness += '''
    var checks = 0
    func check(_ condition: Bool) { precondition(condition); checks += 1 }
    '''
    for name in ['StoryQuizView', 'StoryUserQuizView']:
        harness += f'let {name.lower()} = {name}Harness()\n'
        var = name.lower()
        harness += f'check({var}.canRunQuestionTimer)\n'
        for field in ['showCompletionMessage', 'navigateToQuizResultView', 'hasAnswered', 'showCountdown',
                      'showExplanationModal', 'showHomeModal', 'showSubFlag', 'showModal', 'showAlert', 'questionFullTextPresented']:
            harness += f'{var}.{field} = true; check(!{var}.canRunQuestionTimer); {var}.{field} = false\n'
        for field in ['isBattleVisible', 'isBattleReady', 'isPresenting']:
            harness += f'{var}.{field} = false; check(!{var}.canRunQuestionTimer); {var}.{field} = true\n'
        harness += f'''{var}.scenePhase = .background; check(!{var}.canRunQuestionTimer)
        {var}.scenePhase = .active; {var}.authManager.currentUserId = "other"; check(!{var}.canRunQuestionTimer)
        {var}.authManager.currentUserId = nil; check(!{var}.canRunQuestionTimer)
        {var}.authManager.currentUserId = "owner"; {var}.learningSessionUserID = nil; check(!{var}.canRunQuestionTimer)
        {var}.learningSessionUserID = "owner"; {var}.tutorialNum = 4; check(!{var}.canRunQuestionTimer)
        {var}.tutorialNum = 0; check({var}.canRunQuestionTimer)
        {var}.showCountdown = true; check({var}.canRunCountdown)
        {var}.questionFullTextPresented = true; check(!{var}.canRunCountdown); {var}.questionFullTextPresented = false
        {var}.scenePhase = .inactive; check(!{var}.canRunCountdown)
        {var}.scenePhase = .active; {var}.isBattleVisible = false; check(!{var}.canRunCountdown)
        {var}.isBattleVisible = true; {var}.authManager.currentUserId = "other"; check(!{var}.canRunCountdown)
        {var}.authManager.currentUserId = "owner"; {var}.showHomeModal = true; check(!{var}.canRunCountdown)
        {var}.showHomeModal = false; {var}.showCompletionMessage = true; check(!{var}.canRunCountdown)
        '''
    balance_source = (ROOT / 'Gacha/GachaView.swift').read_text()
    harness += r'''
class BalanceClient {
    var callbacks: [(Result<Int, Error>) -> Void] = []
    func loadUserMoney(completion: @escaping (Result<Int, Error>) -> Void) { callbacks.append(completion) }
}
class GachaConfig { var gachaCost = 300 }
'''
    for name, method in [('Normal', 'fetchUserMoney'), ('Themed', 'refreshMoney')]:
        refresh = declaration(balance_source, 'private func ' + method + '(').replace('private func', 'func')
        refresh = refresh.replace('authManager.loadUserMoney { result in', 'authManager.loadUserMoney { [self] result in')
        harness += 'class ' + name + r'''BalanceHarness {
            var coinReadRequestID = UUID()
            var isLoadingBalance = false, hasLoadedBalance = false, isGachaButtonDisabled = false
            var coinReadError: String?
            var userMoney = 0
            let authManager = BalanceClient()
            let gachaManager = GachaConfig()
        ''' + refresh + '\n}\n'
        var = name.lower() + 'Balance'
        harness += f'''let {var} = {name}BalanceHarness()
        {var}.{method}(); {var}.{method}()
        {var}.authManager.callbacks[1](.success(600))
        {var}.authManager.callbacks[0](.failure(NSError(domain: "old", code: 1)))
        check({var}.userMoney == 600 && {var}.coinReadError == nil && {var}.hasLoadedBalance)
        {var}.{method}(); {var}.{method}()
        {var}.authManager.callbacks[3](.failure(NSError(domain: "new", code: 2)))
        {var}.authManager.callbacks[2](.success(900))
        check(!{var}.hasLoadedBalance && {var}.coinReadError != nil && {var}.userMoney == 600)
        '''
    harness += 'print("PASS: \\(checks) production dungeon lifecycle / stale balance response gates")\n'
    path = scratch / 'main.swift'
    path.write_text(harness)
    subprocess.run(['xcrun', 'swift', str(path)], check=True)
