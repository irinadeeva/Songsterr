//
//  PlayheadView.swift
//  Songsterr
//
//  Created by Irina Deeva on 02/12/25.
//

import UIKit

final class PlayheadView: UIView {
    private let barView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.image = UIImage(resource: ImageResource.cursor)
        return imageView
    }()

    private var isAnimating = false
    private var speed: CGFloat = 100

    override init(frame: CGRect) {
        super.init(frame: frame)
        barView.backgroundColor = UIColor.systemGreen
        barView.layer.cornerRadius = 8
        addSubview(barView)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func layoutSubviews() {
        super.layoutSubviews()
        let barWidth: CGFloat = 8
        let barHeight = bounds.height - 20
        barView.frame = CGRect(x: 0, y: 0, width: barWidth, height: barHeight)
    }

    func start(speed: CGFloat) {
        self.speed = speed
        isAnimating = true
        animateBar()
    }

    private func animateBar() {
        guard isAnimating else { return }
        let barWidth = barView.frame.width
        barView.frame.origin.x = 0
        let distance = bounds.width - barWidth
        let duration = distance / speed

        UIView.animate(withDuration: duration, delay: 0, options: [.curveLinear], animations: {
            self.barView.frame.origin.x = distance
        }) { [weak self] finished in
            guard let self = self, self.isAnimating else { return }
            self.animateBar()
        }
    }

    func stop() {
        isAnimating = false
        barView.layer.removeAllAnimations()
        barView.frame.origin.x = 0
    }
}
