import SwiftUI

@main
struct MediLinkApp: App {
    let persistence = PersistenceController.shared
    @Namespace private var namespace      // 🔥 Added for animations
    
    var body: some Scene {
        WindowGroup {
            SplashView(namespace: namespace)     // 🔥 Start with splash screen
                .environment(\.managedObjectContext, persistence.container.viewContext)
        }
    }
}
