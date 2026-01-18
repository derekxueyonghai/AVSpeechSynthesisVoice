//
//  ContentView.swift
//  AVSpeechSynthesisVoice
//
//  Created by xuederek  on 18/1/26.
//
import AVFoundation
import SwiftUI

struct ContentView: View {
    @EnvironmentObject var speech: SpeechManager

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Text to speak")) {
                    TextEditor(text: $speech.text)
                        .frame(minHeight: 100)
                }

                Section(header: Text("Voice")) {
                    Picker("Voice", selection: $speech.selectedVoiceIndex) {
                        ForEach(Array(speech.voices.enumerated()), id: \ .offset) { idx, voice in
                            Text("\(voice.name) (\(voice.language))").tag(idx)
                        }
                    }
                }

                Section(header: Text("Settings")) {
                    VStack(alignment: .leading) {
                        Text("Rate: \(String(format: "%.2f", speech.rate))")
                        Slider(value: Binding(get: {
                            speech.rate
                        }, set: { new in
                            speech.rate = new
                        }), in: 0.5...1.5, step: 0.05)
                            .accessibilityLabel("Rate")
                    }

                    VStack(alignment: .leading) {
                        Text("Pitch: \(String(format: "%.2f", speech.pitch))")
                        Slider(value: Binding(get: { speech.pitch }, set: { speech.pitch = $0 }), in: 0.5...2.0, step: 0.05)
                            .accessibilityLabel("Pitch")
                    }

                    VStack(alignment: .leading) {
                        Text("Volume: \(String(format: "%.2f", speech.volume))")
                        Slider(value: Binding(get: { speech.volume }, set: { speech.volume = $0 }), in: 0.0...1.0, step: 0.01)
                            .accessibilityLabel("Volume")
                    }
                }

                Section {
                    HStack {
                        Button(action: {
                            speech.speak()
                        }) {
                            Label("Speak", systemImage: "play.fill")
                        }
                        .disabled(speech.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)

                        Spacer()

                        Button(action: {
                            speech.stop()
                        }) {
                            Label("Stop", systemImage: "stop.fill")
                        }
                        .disabled(!speech.isSpeaking)
                    }
                }

                Section {
                    Text(speech.isSpeaking ? "Speaking" : "Idle")
                        .foregroundColor(speech.isSpeaking ? .green : .secondary)
                }
            }
            .navigationTitle("Speech Demo")
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(SpeechManager())
}
