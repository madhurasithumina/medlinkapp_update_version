import SwiftUI

struct SplashView: View {
    var namespace: Namespace.ID
    @State private var isActive = false
    @State private var scale: CGFloat = 0.6
    @State private var opacity = 0.3
    
    var body: some View {
        ZStack {
            if isActive {
                HomeView(namespace: namespace)   // 👉 your real home
                    .transition(.opacity)
            } else {
                VStack(spacing: 16) {
                    Image(systemName: "heart.fill")
                        .font(.system(size: 80))
                        .foregroundColor(.red)
                        .scaleEffect(scale)
                        .opacity(opacity)
                    
                    Text("Medilink AI")
                        .font(.system(size: 32, weight: .bold))
                        .opacity(opacity)
                }
                .onAppear {
                    withAnimation(.easeOut(duration: 1.0)) {
                        self.scale = 1.1
                        self.opacity = 1.0
                    }
                    
                    // ⏳ Delay before showing HomeView
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                        withAnimation(.easeInOut(duration: 0.5)) {
                            self.isActive = true
                        }
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black)
        .ignoresSafeArea()
    }
}
