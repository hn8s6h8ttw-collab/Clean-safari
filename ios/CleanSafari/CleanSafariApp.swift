import SwiftUI
import SafariServices

@main
struct CleanSafariApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var status = "Checking blocker status…"
    @State private var enabled = false

    var body: some View {
        ZStack {
            Color(red: 0.035, green: 0.055, blue: 0.075).ignoresSafeArea()
            VStack(alignment: .leading, spacing: 22) {
                HStack(spacing: 10) {
                    Image(systemName: "shield.lefthalf.filled")
                        .foregroundStyle(Color(red: 0.72, green: 0.95, blue: 0.42))
                    Text("CleanSafari").font(.headline).foregroundStyle(.white)
                }
                Spacer()
                Text("Your web.").font(.system(size: 38, weight: .bold, design: .rounded)).foregroundStyle(.white)
                Text("Less clutter.").font(.system(size: 38, weight: .bold, design: .rounded)).foregroundStyle(Color(red: 0.72, green: 0.95, blue: 0.42))
                Text("A lightweight content blocker for Safari.").foregroundStyle(.white.opacity(0.65))
                HStack {
                    Circle().fill(enabled ? Color.green : Color.orange).frame(width: 9, height: 9)
                    Text(status).font(.subheadline.weight(.semibold)).foregroundStyle(.white)
                    Spacer()
                    Button("Refresh") { refreshStatus() }
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.black)
                        .padding(.horizontal, 15).padding(.vertical, 9)
                        .background(Color(red: 0.72, green: 0.95, blue: 0.42))
                        .clipShape(Capsule())
                }
                .padding(16)
                .background(.white.opacity(0.07))
                .clipShape(RoundedRectangle(cornerRadius: 16))
                VStack(alignment: .leading, spacing: 10) {
                    Text("ENABLE IN SAFARI").font(.caption.bold()).tracking(1.5).foregroundStyle(.white.opacity(0.55))
                    Text("1. Open iPhone Settings → Apps → Safari → Extensions.\n2. Select CleanSafari and turn it on.\n3. Allow it on websites when prompted.")
                        .font(.subheadline).lineSpacing(5).foregroundStyle(.white.opacity(0.8))
                }
                Spacer()
                Text("No analytics. No browsing history collected.")
                    .font(.caption).foregroundStyle(.white.opacity(0.4))
            }
            .padding(26)
        }
        .preferredColorScheme(.dark)
        .onAppear(perform: refreshStatus)
    }

    private func refreshStatus() {
        SFContentBlockerManager.getStateOfContentBlocker(withIdentifier: "com.cleansafari.app.blocker") { state, error in
            DispatchQueue.main.async {
                if let error = error {
                    status = "Not available: \(error.localizedDescription)"
                    enabled = false
                } else {
                    enabled = state?.isEnabled ?? false
                    status = enabled ? "Safari protection is enabled" : "Enable CleanSafari in Safari Settings"
                }
            }
        }
    }
}
