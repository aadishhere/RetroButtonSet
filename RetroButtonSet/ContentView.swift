//
//  ContentView.swift
//  ButtonSet
//
//  Created by Aadish Jain on 31/03/26.
//

import SwiftUI

struct ContentView: View {
    @State private var toggle1 = false
    @State private var toggle2 = false

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {

                    RetroSectionLabel("OFFSET SHADOW")
                    RetroOffsetButton(title: "PRESS ME", bgColor: Color(hex: "#FFF176")) {}
                    RetroSectionLabel("STAMP BUTTON")
                    RetroStampButton(title: "APPROVED") {}
                    RetroSectionLabel("NEO-BRUTALIST BUTTON")
                    RetroChunkyButton(title: "LET'S GO!", bgColor: Color(hex: "#E84393")) {}
                    RetroSectionLabel("SQUARE ICON BUTTONS")
                    HStack(spacing: 14) {
                        RetroSquareIconButton(systemImage: "gamecontroller.fill", bgColor: Color(hex: "#B8FF57")) {}
                        RetroSquareIconButton(systemImage: "star.fill", bgColor: Color(hex: "#FFF176")) {}
                        RetroSquareIconButton(systemImage: "flame.fill", bgColor: Color(hex: "#E84393")) {}
                        RetroSquareIconButton(systemImage: "bolt.fill", bgColor: Color(hex: "#2B4FFF")) {}
                        RetroSquareIconButton(systemImage: "heart.fill", bgColor: Color(hex: "#FF6B2B")) {}
                    }
                    .padding(.horizontal)
                    RetroSectionLabel("BADGE SPLIT BUTTON")
                    RetroBadgeButton(title: "DOWNLOAD NOW", badge: "FREE") {}
                    RetroSectionLabel("TOGGLES BUTTON")
                    RetroToggleButton(title: "NOTIFICATIONS", isOn: $toggle1) {}
                    RetroSectionLabel("PILL BUTTON")
                    RetroPillButton(title: "EXPLORE MORE") {}

                    RetroSectionLabel("TYPEWRITER BUTTON")
                    RetroTypewriterButton(fullTitle: "> RUN PROGRAM") {}
                    RetroSectionLabel("POSTAGE BUTTON")
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 14) {
                            RetroPostageButton(title: "SEND", subtitle: "USA MAIL") {}
                            RetroPostageButton(title: "POST", subtitle: "AIRMAIL") {}
                        }
                        .padding(.horizontal)
                    }
                    RetroSectionLabel("PRICE BUTTON")
                    RetroPriceTagButton(title: "Premium Plan", price: "$9.99") {}
                    RetroSectionLabel("TICKET BUTTON")
                    RetroTicketButton(title: "FESTIVAL PASS", code: "2025") {}
                    RetroSectionLabel("CASSETTE LOADER")
                    RetroCassetteButton()
                    RetroSectionLabel("FLOPPY DISK BUTTON")
                    RetroFloppyButton()
                    RetroSectionLabel("MULTICOLOR BUTTON")
                    RetroStripeButton(title: "Multicolor Button") {}
                    RetroSectionLabel("STAR BUTTON")
                    HStack { RetroStarButton() }
                    .padding(.horizontal)
                    RetroSectionLabel("COUNTDOWN BUTTON")
                    RetroCountdownButton(label: "HOLD TO CONFIRM", seconds: 5) {}
                    RetroSectionLabel("MULTI-STEP BUTTON")
                    RetroMultiStepButton()
                }
                .padding(.top, 20)
            }
            .background(Color(hex: "#F5F0E8").ignoresSafeArea())
            .navigationTitle("Retro Buttons")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct RetroSectionLabel: View {
    let text: String
    init(_ text: String) { self.text = text }

    var body: some View {
        HStack(spacing: 8) {
            Rectangle().fill(Color(hex: "#1A1A1A")).frame(height: 1.5)
            Text(text)
                .font(.system(size: 9, weight: .black, design: .monospaced))
                .tracking(2)
                .foregroundColor(Color(hex: "#1A1A1A"))
                .fixedSize()
            Rectangle().fill(Color(hex: "#1A1A1A")).frame(height: 1.5)
        }
        .padding(.horizontal)
        .padding(.top, 8)
    }
}

#Preview {
    ContentView()
}
