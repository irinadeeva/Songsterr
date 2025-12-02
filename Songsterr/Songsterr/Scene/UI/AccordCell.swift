//
//  AccordCell.swift
//  Songsterr
//
//  Created by Irina Deeva on 02/12/25.
//

import UIKit

final class AccordCell: UITableViewCell {
    static let reuseIdentifier = "AccordCell"

    private let containerView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = 14
        view.layer.masksToBounds = true
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.06
        view.layer.shadowOffset = CGSize(width: 0, height: 1)
        view.layer.shadowRadius = 4
        view.layer.masksToBounds = false
        return view
    }()

    private let accordsImage: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.image = UIImage(resource: ImageResource.placeholder)
        return imageView
    }()

    private let selectionImage: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.image = UIImage(resource: ImageResource.selectionPlaceholder)
        imageView.isHidden = true
        return imageView
    }()

    private let playheadView = PlayheadView()

    var audioURL: URL? {
        guard let bundle = AudioTrackProvider.directoryBundle else { return nil }
        return bundle.url(forResource: "brahms-waltz-15", withExtension: "mp3")
    }

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        contentView.addSubview(containerView)
        containerView.translatesAutoresizingMaskIntoConstraints = false

        let views = [accordsImage, playheadView, selectionImage]
        views.forEach {
            containerView.addSubview($0)
            $0.translatesAutoresizingMaskIntoConstraints = false
        }

        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 0),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: 0),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),

            accordsImage.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            accordsImage.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            accordsImage.topAnchor.constraint(equalTo: containerView.topAnchor),
            accordsImage.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),

            // PlayheadView — поверх accordsImage, на всю область табулатуры
            playheadView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            playheadView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            playheadView.topAnchor.constraint(equalTo: containerView.topAnchor),
            playheadView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),

            selectionImage.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            selectionImage.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            selectionImage.topAnchor.constraint(equalTo: containerView.topAnchor),
            selectionImage.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),
        ])

        contentView.layer.cornerRadius = 8
        contentView.layer.masksToBounds = true

        let selectionBg = UIView()
        selectionBg.backgroundColor = .clear
        selectedBackgroundView = selectionBg

        playheadView.isHidden = true
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func setSelectedState(_ selected: Bool) {
        if selected {
            UIView.animate(withDuration: 0.25) {
                self.selectionImage.isHidden = false
                self.playheadView.isHidden = false
            }

            playheadView.start(speed: 10)
        } else {
            UIView.animate(withDuration: 0.25) {
                self.selectionImage.isHidden = true
                self.playheadView.isHidden = true
            }
            playheadView.stop()
        }
    }
}
