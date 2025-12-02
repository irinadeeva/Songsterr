//
//  AudioPlayerManager.swift
//  Songsterr
//
//  Created by Irina Deeva on 02/12/25.
//

import AVFoundation

class AudioPlayerManager {
    static let shared = AudioPlayerManager()
    private var player: AVAudioPlayer?

    func playLoop(url: URL) {
        stop()
        do {
            player = try AVAudioPlayer(contentsOf: url)
            player?.numberOfLoops = -1 // -1 = бесконечно
            player?.prepareToPlay()
            player?.play()
        } catch {
            print("Audio error: \(error)")
        }
    }

    func stop() {
        player?.stop()
        player = nil
    }
}
