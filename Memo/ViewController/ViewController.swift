//
//  ViewController.swift
//  Memo
//
//  Created by 김민희 on 8/6/25.
//

import UIKit

class ViewController: UIViewController {
    let rootView: MemoListView = MemoListView()
    let memoListKey = "memoList"
    var memoList: [String] = ["1", "2", "3"]

    override func loadView() {
        view = rootView
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        loadMemoList()

        title = "Memo"
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .add,
            target: self,
            action: #selector(didTapAddButton)
        )

        navigationItem.leftBarButtonItem = UIBarButtonItem(
            title: "초기화",
            style: .plain,
            target: self,
            action: #selector(didTapTrashButton)
        )
        navigationItem.leftBarButtonItem?.tintColor = .red

        rootView.memoTableView.dataSource = self
        rootView.memoTableView.delegate = self
        rootView.memoTableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
    }

    @objc func didTapAddButton() {
        let alert = UIAlertController(title: "새 매모", message: "메모를 입력해주세요.", preferredStyle: .alert)

        alert.addTextField { textField in
            textField.placeholder = "메모"
        }

        let addButton = UIAlertAction(title: "추가", style: .default) { _ in
            if let text = alert.textFields?.first?.text, !text.isEmpty {
                self.memoList.append(text)
                self.saveMemoList()
                self.rootView.memoTableView.reloadData()
            }
        }

        let cancelButton = UIAlertAction(title: "취소", style: .default)

        alert.addAction(addButton)
        alert.addAction(cancelButton)
        
        present(alert, animated: true)
    }

    @objc func didTapTrashButton() {
        memoList.removeAll()
        saveMemoList()
        rootView.memoTableView.reloadData()
    }

}

extension ViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return memoList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.textLabel?.text = memoList[indexPath.row]
        return cell
    }

    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            memoList.remove(at: indexPath.row)
            saveMemoList()
            tableView.deleteRows(at: [indexPath], with: .automatic)
        }
    }
}

extension ViewController {
    func saveMemoList() {
        UserDefaults.standard.set(memoList, forKey: memoListKey)
    }

    func loadMemoList() {
        if let saveList = UserDefaults.standard.stringArray(forKey: memoListKey) {
            memoList = saveList
        }
    }
}
