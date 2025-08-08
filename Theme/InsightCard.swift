import SwiftUI

struct InsightCard: View {
    var title: String
    var summary: String
    var actionTitle: String?
    var action: (() -> Void)?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.system(size: 22, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
            Text(summary)
                .font(.system(size: 16, weight: .regular, design: .rounded))
                .foregroundStyle(.white.opacity(0.85))
            
            if let actionTitle = actionTitle {
                Button(actionTitle) {
                    action?()
                }
                .padding(.vertical, 12)
                .frame(maxWidth: .infinity)
                .background(AppColors.accentGreen)
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                .contentShape(Rectangle())
            }
        }
        .padding(22)
        .background(
            LinearGradient(colors: [AppColors.primaryStart, AppColors.primaryEnd], startPoint: .topLeading, endPoint: .bottomTrailing)
                .opacity(0.95)
        )
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .shadow(color: .black.opacity(0.35), radius: 14, x: 0, y: 10)
    }
}