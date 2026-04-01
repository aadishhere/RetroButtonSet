//
//  RetroButtons.swift
//  ButtonSet
//
//  Created by Aadish Jain on 31/03/26.
//

import SwiftUI

struct RetroColors {
    static let black      = Color(hex: "#1A1A1A")
    static let yellow     = Color(hex: "#FFF176")
    static let lime       = Color(hex: "#B8FF57")
    static let pink       = Color(hex: "#E84393")
    static let cream      = Color(hex: "#FAFFD6")
    static let orange     = Color(hex: "#FF6B2B")
    static let red        = Color(hex: "#C0392B")
    static let blue       = Color(hex: "#2B4FFF")
    static let teal       = Color(hex: "#00C9A7")
    static let paper      = Color(hex: "#FFF8F0")
    static let darkGreen  = Color(hex: "#1A3A2A")
    static let tan        = Color(hex: "#D4A96A")
    static let darkBg     = Color(hex: "#1A1A2E")
    static let reel       = Color(hex: "#3A3020")
}

struct RetroOffsetButton: View {
    var title: String
    var bgColor: Color = RetroColors.yellow
    var action: () -> Void
    @State private var pressed = false

    var body: some View {
        Button(action: {
            withAnimation(.easeInOut(duration: 0.08)) { pressed = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.14) {
                withAnimation(.easeInOut(duration: 0.08)) { pressed = false }
            }
            action()
        }) {
            ZStack {
                RoundedRectangle(cornerRadius: 6)
                    .fill(RetroColors.black)
                    .offset(x: pressed ? 0 : 4, y: pressed ? 0 : 4)
                RoundedRectangle(cornerRadius: 6)
                    .fill(bgColor)
                    .overlay(RoundedRectangle(cornerRadius: 6).stroke(RetroColors.black, lineWidth: 2))
                    .offset(x: pressed ? 4 : 0, y: pressed ? 4 : 0)
                Text(title)
                    .font(.system(size: 15, weight: .black, design: .monospaced))
                    .foregroundColor(RetroColors.black)
                    .offset(x: pressed ? 4 : 0, y: pressed ? 4 : 0)
            }
            .frame(maxWidth: .infinity).frame(height: 52)
        }
        .padding(.horizontal)
    }
}

struct RetroStampButton: View {
    var title: String
    var action: () -> Void
    @State private var stamped = false

    var body: some View {
        Button(action: {
            withAnimation(.spring(response: 0.15, dampingFraction: 0.4)) { stamped = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.55) {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) { stamped = false }
            }
            action()
        }) {
            Text(title)
                .font(.system(size: 16, weight: .black, design: .monospaced))
                .tracking(3)
                .foregroundColor(RetroColors.red)
                .frame(maxWidth: .infinity).frame(height: 52)
                .background(RetroColors.paper)
                .overlay(RoundedRectangle(cornerRadius: 4).stroke(RetroColors.red, lineWidth: stamped ? 4 : 2.5))
                .clipShape(RoundedRectangle(cornerRadius: 4))
                .scaleEffect(stamped ? 0.94 : 1.0)
                .rotationEffect(.degrees(stamped ? -1.5 : 0))
        }
        .padding(.horizontal)
    }
}

struct RetroChunkyButton: View {
    var title: String
    var bgColor: Color = RetroColors.pink
    var action: () -> Void
    @State private var pressed = false

    var body: some View {
        Button(action: {
            withAnimation(.easeInOut(duration: 0.08)) { pressed = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                withAnimation(.easeInOut(duration: 0.1)) { pressed = false }
            }
            action()
        }) {
            Text(title)
                .font(.system(size: 15, weight: .black, design: .monospaced))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity).frame(height: 54)
                .background(bgColor)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(RetroColors.black, lineWidth: 2.5))
                .shadow(color: RetroColors.black, radius: 0, x: pressed ? 0 : 5, y: pressed ? 0 : 5)
                .offset(x: pressed ? 5 : 0, y: pressed ? 5 : 0)
        }
        .padding(.horizontal)
    }
}

struct RetroSquareIconButton: View {
    var systemImage: String
    var bgColor: Color = RetroColors.lime
    var action: () -> Void
    @State private var pressed = false

    var body: some View {
        Button(action: {
            withAnimation(.easeInOut(duration: 0.08)) { pressed = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                withAnimation(.easeInOut(duration: 0.1)) { pressed = false }
            }
            action()
        }) {
            Image(systemName: systemImage)
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(RetroColors.black)
                .frame(width: 54, height: 54)
                .background(bgColor)
                .clipShape(RoundedRectangle(cornerRadius: 6))
                .overlay(RoundedRectangle(cornerRadius: 6).stroke(RetroColors.black, lineWidth: 2.5))
                .shadow(color: RetroColors.black, radius: 0, x: pressed ? 0 : 4, y: pressed ? 0 : 4)
                .offset(x: pressed ? 4 : 0, y: pressed ? 4 : 0)
        }
    }
}

struct RetroBadgeButton: View {
    var title: String
    var badge: String
    var action: () -> Void
    @State private var pressed = false

    var body: some View {
        Button(action: {
            withAnimation(.spring(response: 0.2, dampingFraction: 0.4)) { pressed = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                withAnimation { pressed = false }
            }
            action()
        }) {
            HStack(spacing: 0) {
                Text(title)
                    .font(.system(size: 14, weight: .black, design: .monospaced))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity).frame(height: 50)
                    .background(RetroColors.black)
                Text(badge)
                    .font(.system(size: 13, weight: .black, design: .monospaced))
                    .foregroundColor(RetroColors.black)
                    .frame(width: 60, height: 50)
                    .background(RetroColors.yellow)
            }
            .clipShape(RoundedRectangle(cornerRadius: 6))
            .overlay(RoundedRectangle(cornerRadius: 6).stroke(RetroColors.black, lineWidth: 2))
        }
        .scaleEffect(pressed ? 0.96 : 1.0)
        .padding(.horizontal)
    }
}

struct RetroToggleButton: View {
    var title: String
    @Binding var isOn: Bool
    var action: () -> Void

    var body: some View {
        Button(action: {
            withAnimation(.spring(response: 0.25, dampingFraction: 0.6)) { isOn.toggle() }
            action()
        }) {
            HStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(isOn ? RetroColors.lime : Color(hex: "#DDDDDD"))
                        .frame(width: 38, height: 22)
                        .overlay(RoundedRectangle(cornerRadius: 4).stroke(RetroColors.black, lineWidth: 2))
                    Circle()
                        .fill(RetroColors.black)
                        .frame(width: 14, height: 14)
                        .offset(x: isOn ? 8 : -8)
                }
                Text(title)
                    .font(.system(size: 14, weight: .black, design: .monospaced))
                    .foregroundColor(RetroColors.black)
                Spacer()
                Text(isOn ? "ON" : "OFF")
                    .font(.system(size: 11, weight: .black, design: .monospaced))
                    .foregroundColor(isOn ? RetroColors.darkGreen : Color(hex: "#999999"))
            }
            .padding(.horizontal, 16)
            .frame(maxWidth: .infinity).frame(height: 50)
            .background(isOn ? RetroColors.cream : Color(hex: "#F0F0F0"))
            .clipShape(RoundedRectangle(cornerRadius: 6))
            .overlay(RoundedRectangle(cornerRadius: 6).stroke(RetroColors.black, lineWidth: 2))
        }
        .padding(.horizontal)
    }
}

struct RetroPillButton: View {
    var title: String
    var action: () -> Void
    @State private var pressed = false

    var body: some View {
        Button(action: {
            withAnimation(.easeInOut(duration: 0.08)) { pressed = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                withAnimation { pressed = false }
            }
            action()
        }) {
            Text(title)
                .font(.system(size: 14, weight: .black, design: .monospaced))
                .tracking(2)
                .foregroundColor(RetroColors.black)
                .frame(maxWidth: .infinity).frame(height: 50)
                .background(RetroColors.cream)
                .clipShape(Capsule())
                .overlay(Capsule().stroke(RetroColors.black, lineWidth: 2.5))
                .shadow(color: RetroColors.black, radius: 0, x: pressed ? 0 : 4, y: pressed ? 0 : 4)
                .offset(x: pressed ? 4 : 0, y: pressed ? 4 : 0)
        }
        .padding(.horizontal)
    }
}

struct RetroTypewriterButton: View {
    var fullTitle: String
    var action: () -> Void
    @State private var displayed = ""
    @State private var typing = false
    @State private var cursorVisible = true

    var body: some View {
        Button(action: {
            guard !typing else { return }
            displayed = ""
            typing = true
            for (i, char) in fullTitle.enumerated() {
                DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.07) {
                    displayed.append(char)
                    if displayed.count == fullTitle.count { typing = false }
                }
            }
            action()
        }) {
            ZStack {
                RoundedRectangle(cornerRadius: 4)
                    .fill(RetroColors.black)
                    .offset(x: 4, y: 4)
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color(hex: "#1A3A2A"))
                    .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color(hex: "#00FF41"), lineWidth: 1.5))
                HStack(spacing: 0) {
                    Text(displayed.isEmpty ? fullTitle : displayed)
                        .font(.system(size: 14, weight: .bold, design: .monospaced))
                        .foregroundColor(Color(hex: "#00FF41"))
                    if typing {
                        Rectangle()
                            .fill(Color(hex: "#00FF41"))
                            .frame(width: 8, height: 16)
                            .opacity(cursorVisible ? 1 : 0)
                    }
                }
            }
            .frame(maxWidth: .infinity).frame(height: 52)
        }
        .padding(.horizontal)
        .onAppear {
            withAnimation(.easeInOut(duration: 0.5).repeatForever()) { cursorVisible.toggle() }
        }
    }
}

struct RetroPostageButton: View {
    var title: String
    var subtitle: String
    var action: () -> Void
    @State private var pressed = false

    var body: some View {
        Button(action: {
            withAnimation(.spring(response: 0.2, dampingFraction: 0.45)) { pressed = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) { withAnimation { pressed = false } }
            action()
        }) {
            ZStack {
                RoundedRectangle(cornerRadius: 4)
                    .stroke(style: StrokeStyle(lineWidth: 2, dash: [6, 4]))
                    .foregroundColor(RetroColors.black)
                    .padding(6)
                VStack(spacing: 4) {
                    Text(subtitle)
                        .font(.system(size: 9, weight: .bold, design: .monospaced))
                        .tracking(3)
                        .foregroundColor(RetroColors.red)
                    Text(title)
                        .font(.system(size: 18, weight: .black, design: .monospaced))
                        .foregroundColor(RetroColors.black)
                    Text("★  ★  ★")
                        .font(.system(size: 8))
                        .foregroundColor(RetroColors.red)
                }
            }
            .frame(width: 120, height: 100)
            .background(RetroColors.paper)
            .clipShape(RoundedRectangle(cornerRadius: 6))
            .overlay(RoundedRectangle(cornerRadius: 6).stroke(RetroColors.black, lineWidth: 1.5))
            .scaleEffect(pressed ? 0.94 : 1.0)
            .shadow(color: RetroColors.black.opacity(0.25), radius: 4, x: 2, y: 2)
        }
    }
}

struct RetroPriceTagButton: View {
    var title: String
    var price: String
    var action: () -> Void
    @State private var pressed = false

    var body: some View {
        Button(action: {
            withAnimation(.easeInOut(duration: 0.08)) { pressed = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) { withAnimation { pressed = false } }
            action()
        }) {
            HStack(spacing: 0) {
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(title)
                            .font(.system(size: 15, weight: .black, design: .monospaced))
                            .foregroundColor(.white)
                        Text("TAP TO BUY")
                            .font(.system(size: 8, weight: .bold, design: .monospaced))
                            .tracking(1)
                            .foregroundColor(.white.opacity(0.6))
                    }
                    Spacer()
                }
                .padding(.horizontal, 16)
                .frame(maxWidth: .infinity).frame(height: 54)
                .background(RetroColors.black)

                ZStack {
                    RetroColors.yellow
                    Text(price)
                        .font(.system(size: 16, weight: .black, design: .monospaced))
                        .foregroundColor(RetroColors.black)
                }
                .frame(width: 68, height: 54)
            }
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(RetroColors.black, lineWidth: 2))
            .shadow(color: RetroColors.black, radius: 0, x: pressed ? 0 : 5, y: pressed ? 0 : 5)
            .offset(x: pressed ? 5 : 0, y: pressed ? 5 : 0)
        }
        .padding(.horizontal)
    }
}

struct RetroTicketButton: View {
    var title: String
    var code: String
    var action: () -> Void
    @State private var pressed = false

    var body: some View {
        Button(action: {
            withAnimation(.spring(response: 0.2, dampingFraction: 0.45)) { pressed = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) { withAnimation { pressed = false } }
            action()
        }) {
            HStack(spacing: 0) {
                VStack(alignment: .leading, spacing: 3) {
                    Text("✦ ADMIT ONE ✦")
                        .font(.system(size: 8, weight: .black, design: .monospaced))
                        .tracking(1)
                        .foregroundColor(RetroColors.red.opacity(0.7))
                    Text(title)
                        .font(.system(size: 16, weight: .black, design: .monospaced))
                        .foregroundColor(RetroColors.black)
                }
                .padding(.leading, 16)
                Spacer()
                VStack(spacing: 4) {
                    ForEach(0..<6) { _ in
                        Circle().fill(Color(hex: "#F0EBE0")).frame(width: 6, height: 6)
                    }
                }
                .padding(.horizontal, 4)
                VStack(spacing: 2) {
                    Text(code)
                        .font(.system(size: 13, weight: .black, design: .monospaced))
                        .rotationEffect(.degrees(-90))
                        .foregroundColor(RetroColors.black)
                }
                .frame(width: 44)
                .padding(.trailing, 8)
            }
            .frame(maxWidth: .infinity).frame(height: 64)
            .background(RetroColors.paper)
            .clipShape(RoundedRectangle(cornerRadius: 6))
            .overlay(RoundedRectangle(cornerRadius: 6).stroke(RetroColors.black, lineWidth: 2))
            .shadow(color: RetroColors.black, radius: 0, x: pressed ? 0 : 4, y: pressed ? 0 : 4)
            .offset(x: pressed ? 4 : 0, y: pressed ? 4 : 0)
        }
        .padding(.horizontal)
    }
}

struct RetroCassetteButton: View {
    @State private var loading = false
    @State private var progress: Double = 0
    @State private var done = false
    @State private var reelAngle: Double = 0

    var body: some View {
        Button(action: {
            guard !loading else { return }
            if done { withAnimation { done = false; progress = 0 }; return }
            loading = true
            Timer.scheduledTimer(withTimeInterval: 0.03, repeats: true) { t in
                reelAngle += 12
                progress += 0.016
                if progress >= 1.0 {
                    t.invalidate()
                    withAnimation { loading = false; done = true }
                }
            }
        }) {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(RetroColors.darkBg)
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(RetroColors.black, lineWidth: 2.5))
                if loading {
                    GeometryReader { geo in
                        Rectangle()
                            .fill(RetroColors.tan.opacity(0.35))
                            .frame(width: geo.size.width * progress)
                    }
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                }
                HStack(spacing: 16) {
                    ZStack {
                        Circle().fill(RetroColors.reel).frame(width: 28, height: 28)
                        Circle().stroke(RetroColors.tan, lineWidth: 2).frame(width: 28, height: 28)
                        Image(systemName: "asterisk")
                            .font(.system(size: 10, weight: .black))
                            .foregroundColor(RetroColors.tan)
                            .rotationEffect(.degrees(reelAngle))
                    }
                    Text(done ? "◀◀ REWIND" : loading ? "▶ PLAYING \(Int(progress * 100))%" : "▶ PRESS PLAY")
                        .font(.system(size: 11, weight: .black, design: .monospaced))
                        .foregroundColor(done ? RetroColors.lime : RetroColors.yellow)
                    ZStack {
                        Circle().fill(RetroColors.reel).frame(width: 28, height: 28)
                        Circle().stroke(RetroColors.tan, lineWidth: 2).frame(width: 28, height: 28)
                        Image(systemName: "asterisk")
                            .font(.system(size: 10, weight: .black))
                            .foregroundColor(RetroColors.tan)
                            .rotationEffect(.degrees(-reelAngle * 0.7))
                    }
                }
            }
            .frame(maxWidth: .infinity).frame(height: 62)
            .shadow(color: RetroColors.black, radius: 0, x: 4, y: 4)
        }
        .padding(.horizontal)
        .animation(.easeInOut(duration: 0.3), value: done)
    }
}

struct RetroFloppyButton: View {
    @State private var progress: Double = 0
    @State private var loading = false
    @State private var done = false

    var body: some View {
        Button(action: {
            guard !loading else { return }
            if done { withAnimation { done = false; progress = 0 }; return }
            loading = true
            Timer.scheduledTimer(withTimeInterval: 0.04, repeats: true) { t in
                progress += 0.02
                if progress >= 1.0 {
                    t.invalidate()
                    withAnimation { loading = false; done = true }
                }
            }
        }) {
            HStack(spacing: 14) {
                ZStack {
                    RoundedRectangle(cornerRadius: 3)
                        .fill(RetroColors.reel)
                        .frame(width: 38, height: 38)
                    if loading {
                        Circle()
                            .trim(from: 0, to: progress)
                            .stroke(RetroColors.lime, lineWidth: 3)
                            .frame(width: 22, height: 22)
                            .rotationEffect(.degrees(-90))
                    } else {
                        Image(systemName: done ? "checkmark" : "square.and.arrow.down")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(done ? RetroColors.lime : RetroColors.yellow)
                    }
                }
                VStack(alignment: .leading, spacing: 2) {
                    Text(done ? "SAVED TO DISK" : loading ? "WRITING..." : "SAVE TO DISK")
                        .font(.system(size: 13, weight: .black, design: .monospaced))
                        .foregroundColor(done ? RetroColors.lime : RetroColors.yellow)
                    if loading {
                        Text("\(Int(progress * 100))% COMPLETE")
                            .font(.system(size: 9, weight: .bold, design: .monospaced))
                            .foregroundColor(RetroColors.yellow.opacity(0.6))
                    }
                }
                Spacer()
            }
            .padding(.horizontal, 14)
            .frame(maxWidth: .infinity).frame(height: 60)
            .background(RetroColors.darkBg)
            .clipShape(RoundedRectangle(cornerRadius: 6))
            .overlay(RoundedRectangle(cornerRadius: 6).stroke(RetroColors.yellow.opacity(0.5), lineWidth: 1.5))
            .shadow(color: RetroColors.black, radius: 0, x: 4, y: 4)
        }
        .padding(.horizontal)
        .animation(.easeInOut(duration: 0.3), value: done)
    }
}

struct RetroStripeButton: View {
    var title: String
    var action: () -> Void
    @State private var pressed = false
    let stripes: [Color] = [Color(hex: "#E63946"), Color(hex: "#F4A261"), Color(hex: "#2A9D8F"), Color(hex: "#264653")]

    var body: some View {
        Button(action: {
            withAnimation(.easeInOut(duration: 0.08)) { pressed = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) { withAnimation { pressed = false } }
            action()
        }) {
            ZStack {
                HStack(spacing: 0) {
                    ForEach(0..<stripes.count, id: \.self) { i in stripes[i].frame(maxWidth: .infinity) }
                }
                .clipShape(RoundedRectangle(cornerRadius: 6))
                Text(title)
                    .font(.system(size: 15, weight: .black, design: .monospaced))
                    .foregroundColor(.white)
                    .padding(.horizontal, 20).padding(.vertical, 10)
                    .background(RetroColors.black.opacity(0.55))
                    .clipShape(RoundedRectangle(cornerRadius: 4))
            }
            .frame(maxWidth: .infinity).frame(height: 52)
            .overlay(RoundedRectangle(cornerRadius: 6).stroke(RetroColors.black, lineWidth: 2.5))
            .shadow(color: RetroColors.black, radius: 0, x: pressed ? 0 : 4, y: pressed ? 0 : 4)
            .offset(x: pressed ? 4 : 0, y: pressed ? 4 : 0)
        }
        .padding(.horizontal)
    }
}

struct RetroStarButton: View {
    @State private var starred = false
    @State private var bounced = false

    var body: some View {
        Button(action: {
            withAnimation(.spring(response: 0.2, dampingFraction: 0.25)) { starred.toggle(); bounced = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) { withAnimation { bounced = false } }
        }) {
            HStack(spacing: 12) {
                Text(starred ? "★" : "☆")
                    .font(.system(size: 26))
                    .foregroundColor(RetroColors.black)
                    .scaleEffect(bounced ? 1.4 : 1.0)
                Text(starred ? "STARRED!" : "STAR THIS")
                    .font(.system(size: 13, weight: .black, design: .monospaced))
                    .foregroundColor(RetroColors.black)
            }
            .padding(.horizontal, 20)
            .frame(height: 50)
            .background(starred ? RetroColors.yellow : RetroColors.paper)
            .clipShape(Capsule())
            .overlay(Capsule().stroke(RetroColors.black, lineWidth: 2.5))
            .shadow(color: RetroColors.black, radius: 0, x: 3, y: 3)
        }
        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: starred)
    }
}

struct RetroCountdownButton: View {
    var label: String
    var seconds: Int = 5
    var action: () -> Void
    @State private var remaining: Int
    @State private var running = false

    init(label: String, seconds: Int = 5, action: @escaping () -> Void) {
        self.label = label; self.seconds = seconds; self.action = action
        _remaining = State(initialValue: seconds)
    }

    var body: some View {
        Button(action: {
            guard !running else { return }
            running = true; remaining = seconds
            Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { t in
                remaining -= 1
                if remaining <= 0 {
                    t.invalidate()
                    withAnimation { running = false; remaining = seconds }
                    action()
                }
            }
        }) {
            HStack(spacing: 0) {
                Text(label)
                    .font(.system(size: 13, weight: .black, design: .monospaced))
                    .foregroundColor(running ? RetroColors.yellow : RetroColors.black)
                    .frame(maxWidth: .infinity).frame(height: 52)
                    .background(running ? RetroColors.black : RetroColors.lime)
                Text(running ? "\(remaining)s" : "GO")
                    .font(.system(size: 16, weight: .black, design: .monospaced))
                    .foregroundColor(running ? RetroColors.black : .white)
                    .frame(width: 58, height: 52)
                    .background(running ? RetroColors.yellow : RetroColors.red)
            }
            .clipShape(RoundedRectangle(cornerRadius: 6))
            .overlay(RoundedRectangle(cornerRadius: 6).stroke(RetroColors.black, lineWidth: 2.5))
            .shadow(color: RetroColors.black, radius: 0, x: 4, y: 4)
        }
        .padding(.horizontal)
        .animation(.easeInOut(duration: 0.2), value: running)
    }
}

struct RetroMultiStepButton: View {
    @State private var step = 0
    let steps = ["READY", "CONFIRM?", "WORKING..", "DONE!"]
    let colors: [Color] = [RetroColors.lime, RetroColors.yellow, RetroColors.orange, RetroColors.teal]

    var body: some View {
        Button(action: {
            guard step < steps.count - 1 else { withAnimation { step = 0 }; return }
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) { step += 1 }
            if step == 2 {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) { step = 3 }
                }
            }
        }) {
            HStack(spacing: 0) {
                HStack(spacing: 6) {
                    ForEach(0..<steps.count, id: \.self) { i in
                        Circle()
                            .fill(i <= step ? RetroColors.black : Color(hex: "#CCCCCC"))
                            .frame(width: i == step ? 10 : 6, height: i == step ? 10 : 6)
                    }
                }
                .padding(.leading, 14)
                Spacer()
                Text(steps[step])
                    .font(.system(size: 14, weight: .black, design: .monospaced))
                    .foregroundColor(RetroColors.black)
                    .transition(.push(from: .bottom))
                    .id(step)
                Spacer()
                Text("→")
                    .font(.system(size: 14, weight: .black, design: .monospaced))
                    .foregroundColor(step == steps.count - 1 ? RetroColors.black.opacity(0) : RetroColors.black)
                    .padding(.trailing, 14)
            }
            .frame(maxWidth: .infinity).frame(height: 52)
            .background(colors[step])
            .clipShape(RoundedRectangle(cornerRadius: 6))
            .overlay(RoundedRectangle(cornerRadius: 6).stroke(RetroColors.black, lineWidth: 2.5))
            .shadow(color: RetroColors.black, radius: 0, x: 4, y: 4)
        }
        .padding(.horizontal)
        .disabled(step == 2)
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: step)
    }
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default: (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(.sRGB, red: Double(r)/255, green: Double(g)/255, blue: Double(b)/255, opacity: Double(a)/255)
    }
}
