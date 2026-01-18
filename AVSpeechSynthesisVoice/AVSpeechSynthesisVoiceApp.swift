//
//  AVSpeechSynthesisVoiceApp.swift
//  AVSpeechSynthesisVoice
//
//  Created by xuederek  on 18/1/26.
//

import SwiftUI

@main
struct AVSpeechSynthesisVoiceApp: App {
    @StateObject private var speech = SpeechManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(speech)
        }
    }
}
