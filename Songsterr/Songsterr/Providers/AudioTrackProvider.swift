//
//  AudioTrackProvider.swift
//  Songsterr
//
//  Created by Irina Deeva on 02/12/25.
//

import Foundation

final class AudioTrackProvider {
    struct Constants {
        static let audioDirectory = "Audio"
    }

    static var directoryBundle: Bundle? {
        guard let bundlePath = Bundle.main.path(forResource: Constants.audioDirectory,
                                                ofType: "bundle"),
              let bundle = Bundle(path: bundlePath) else { return nil }
        return bundle
    }
}
