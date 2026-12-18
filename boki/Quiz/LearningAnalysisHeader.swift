import SwiftUI

struct LearningAnalysisHeader: View {
    var body: some View {
        Text("学習分析")
            .font(.system(size: 18, weight: .bold))
            .foregroundStyle(.primary)
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(.ultraThinMaterial)
    }
}

