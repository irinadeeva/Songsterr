//
//  ViewController.swift
//  Songsterr
//
//  Created by Irina Deeva on 02/12/25.
//

import UIKit

class AccordsViewController: UIViewController {
    private lazy var accordsTable: UITableView = {
        let tableView = UITableView()
        tableView.register(AccordCell.self, forCellReuseIdentifier: AccordCell.reuseIdentifier)
        tableView.allowsMultipleSelection = false
        tableView.dataSource = self
        tableView.delegate = self
        tableView.separatorStyle = .none
        tableView.showsVerticalScrollIndicator = false
        tableView.backgroundColor = .clear
        return tableView
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    private func setupUI() {
        view.backgroundColor = .white
        view.addSubview(accordsTable)
        accordsTable.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            accordsTable.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            accordsTable.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            accordsTable.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            accordsTable.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
}

extension AccordsViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        10
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        150
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: AccordCell.reuseIdentifier, for: indexPath) as? AccordCell else {
            return UITableViewCell()
        }

        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let cell = tableView.cellForRow(at: indexPath) as? AccordCell,
                let url = cell.audioURL else { return }

        cell.setSelectedState(true)
        AudioPlayerManager.shared.playLoop(url: url)
    }

    func tableView(_ tableView: UITableView, didDeselectRowAt indexPath: IndexPath) {
        guard let cell = tableView.cellForRow(at: indexPath) as? AccordCell else { return }
        cell.setSelectedState(false)
        AudioPlayerManager.shared.stop()
    }
}
