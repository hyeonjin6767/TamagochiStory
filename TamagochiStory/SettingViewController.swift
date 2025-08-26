//
//  SettingViewController.swift
//  TamagochiStory
//
//  Created by 박현진 on 8/22/25.
//

import UIKit
import SnapKit
import RxSwift
import RxCocoa

class SettingViewController: UIViewController {

    let settingListTableview = {
        let tableView = UITableView()
        tableView.keyboardDismissMode = .onDrag
        tableView.register(SettingTableViewCell.self, forCellReuseIdentifier: SettingTableViewCell.identifier)
        return tableView
    }()
    
    let disposeBag = DisposeBag()
    
    let settingList = ["내 이름 설정하기", "다마고치 변경하기", "데이터 초기화"]
    lazy var items = BehaviorSubject(value: settingList)
    
    var nameBowl = ""

    override func viewDidLoad() {
        super.viewDidLoad()
        print(#function)
        view.backgroundColor = .white
        configure()
        bind()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
//        nameBowl = ""
        if let name = UserDefaults.standard.string(forKey: NameViewModel.userdefaultsKey) {
            nameBowl = name
            print(" 설정화면에서 이름 저장 확인 : ",nameBowl)
        }
        settingListTableview.reloadData()

    }
    
    func bind() {
                 
        items
            .bind(to: settingListTableview.rx.items) { (tableView, row, element) in
                
                let cell = tableView.dequeueReusableCell(withIdentifier: SettingTableViewCell.identifier) as! SettingTableViewCell
                cell.settingListNameLabel.text = element
                
                if element == self.settingList[0] {
                    if let nickname = UserDefaults.standard.string(forKey: NameViewModel.userdefaultsKey) {
                        cell.rightSideButton.setTitle(nickname, for: .normal)
                    } else {
                        cell.rightSideButton.setTitle(self.nameBowl, for: .normal)
                    }
                }
                
                cell.rightSideButton.rx.tap
                    .filter { element == self.settingList[0] }
                    .bind(with: self) { owner, _ in
                        print("\(element) 버튼 클릭")
                        
                        let vc = NameViewController()
                        owner.navigationController?.pushViewController(vc, animated: true)
                    }
                    .disposed(by: cell.disposeBag)
                
                cell.rightSideButton.rx.tap
                    .filter { element == self.settingList[1] }
                    .bind(with: self) { owner, _ in
                        print("\(element) 버튼 클릭")
                        let vc = MainViewController()
                        owner.navigationController?.pushViewController(vc, animated: true)
                    }
                    .disposed(by: cell.disposeBag)
                
                cell.rightSideButton.rx.tap
                    .filter { element == self.settingList[2] }
                    .bind(with: self) { owner, _ in
                        print("\(element) 버튼 클릭")
                        
                      
                    }
                    .disposed(by: cell.disposeBag)
                
                return cell
            }
            .disposed(by: disposeBag)
    }

    private func configure() {
        view.addSubview(settingListTableview)
        settingListTableview.snp.makeConstraints {
            $0.edges.equalTo(view.safeAreaLayoutGuide)
        }

    }
}
