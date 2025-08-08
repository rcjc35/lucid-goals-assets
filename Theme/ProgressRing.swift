import SwiftUI

struct ProgressRing: View {
    var progress: Double // 0.0 ... 1.0
    
    var body: some View {
        ZStack {
            Circle()
                .stroke(lineWidth: 18)
                .opacity(0.15)
                .foregroundStyle(.linearGradient(colors: [.white.opacity(0.2), .white.opacity(0.05)], startPoint: .top, endPoint: .bottom))
            
            AngularGradient(gradient: Gradient(colors: [AppColors.primaryStart, AppColors.primaryEnd]), center: .center)
                .mask(
                    Circle()
                        .trim(from: 0, to: progress)
                        .stroke(style: StrokeStyle(lineWidth: 18, lineCap: .round))
                        .rotation(Angle(degrees: -90))
                )
        }
        .padding(8)
        .shadow(radius: 8)
        .animation(.easeOut(duration: 0.6), value: progress)
    }
}