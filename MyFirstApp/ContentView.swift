import SwiftUI

struct ContentView: View {
    @State private var tapped = false

    var body: some View {
        VStack(spacing: 28) {
            Image(systemName: tapped ? "checkmark.seal.fill" : "gauge.with.dots.needle.bottom.50percent")
                .font(.system(size: 72))
                .foregroundStyle(tapped ? .green : .blue)
                .animation(.spring(response: 0.4), value: tapped)

            Text("1monitor")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text(tapped ? "🎉 成功运行在真机上！" : "点击下方按钮试试")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .animation(.easeInOut, value: tapped)

            Button(action: { tapped.toggle() }) {
                Label(
                    tapped ? "重置" : "点我验证",
                    systemImage: tapped ? "arrow.counterclockwise" : "hand.tap"
                )
                .font(.headline)
                .padding(.horizontal, 32)
                .padding(.vertical, 14)
                .background(tapped ? Color.green : Color.blue)
                .foregroundStyle(.white)
                .clipShape(Capsule())
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
