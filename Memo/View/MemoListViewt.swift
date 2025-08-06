//
//  MemoListViewt.swift
//  Memo
//
//  Created by 김민희 on 8/6/25.
//

import UIKit

class MemoListView: UIView {
    let memoTableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        return tableView
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .white
        setupViews()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension MemoListView {
    func setupViews() {
        addSubview(memoTableView)

        setupConstraints()
    }
    
    func setupConstraints() {
        memoTableView.topAnchor.constraint(equalTo: self.topAnchor).isActive = true
        memoTableView.bottomAnchor.constraint(equalTo: self.bottomAnchor).isActive = true
        memoTableView.leftAnchor.constraint(equalTo: self.leftAnchor).isActive = true
        memoTableView.rightAnchor.constraint(equalTo: self.rightAnchor).isActive = true
    }
}
