//
//  ViewController.swift
//  TurkcellAralikMultiPage
//
//  Created by Sefa Aycicek on 9.12.2025.
//

import UIKit
import SnapKit

// Modal
// Navigation
// Tabbar

class ViewController: UIViewController {

    override func viewDidLoad() {
        self.title = "Yeni Ekran"
        super.viewDidLoad()
        addTextField2()
        addNavigationButtons()
        
    }
    
    func addTextField1() {
        let textField = UITextField()
        textField.placeholder = "Adınız..."
        textField.borderStyle = .roundedRect
        
        textField.translatesAutoresizingMaskIntoConstraints = false
        
        self.view.addSubview(textField)
        //textField.removeFromSuperview()
        
        var constraints: [NSLayoutConstraint] = []
        
        constraints.append(textField.leadingAnchor.constraint(equalTo: self.view.leadingAnchor, constant: 20))
        constraints.append(textField.trailingAnchor.constraint(equalTo: self.view.trailingAnchor, constant: -20))
        constraints.append(textField.topAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.topAnchor, constant: 20))
        //constraints.append(textField.widthAnchor.constraint(equalToConstant: 200))
        //constraints.append(textField.heightAnchor.constraint(equalToConstant: 40))
        
        let button = UIButton(type: .system)
        button.setTitle("Tap me", for: .normal)
        button.setTitle("You Tapped!", for: .highlighted)
        button.translatesAutoresizingMaskIntoConstraints = false
        self.view.addSubview(button)
        
        constraints.append(button.topAnchor.constraint(equalTo: textField.bottomAnchor, constant: 20))
        constraints.append(button.trailingAnchor.constraint(equalTo: textField.trailingAnchor))
        
        NSLayoutConstraint.activate(constraints)
    }
    
    func addTextField2() {
        let textField = UITextField()
        textField.placeholder = "Adınız..."
        textField.borderStyle = .roundedRect
        
        textField.translatesAutoresizingMaskIntoConstraints = false
        
        self.view.addSubview(textField)
        
        let button = UIButton(type: .system)
        button.setTitle("Tap me", for: .normal)
        button.setTitle("You Tapped!", for: .highlighted)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
        self.view.addSubview(button)
        
        textField.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(20)
            make.top.equalTo(self.view.safeAreaLayoutGuide.snp.top).offset(20)
            make.trailing.equalToSuperview().offset(-20)//.inset(20)
        }
        
        button.snp.makeConstraints { make in
            make.top.equalTo(textField.snp.bottom).offset(20)
            make.trailing.equalTo(textField.snp.trailing)
        }
        
    }
    
    func addNavigationButtons() {
        /*self.navigationItem.trailingItemGroups = [
            UIBarButtonItemGroup(barButtonItems: [
                UIBarButtonItem(image: UIImage(systemName: "eraser"), style: .plain, target: self, action: #selector(buttonTapped)),
                UIBarButtonItem(image: UIImage(systemName: "trash"), style: .plain, target: self, action: #selector(buttonTapped)),
                UIBarButtonItem(image: UIImage(systemName: "heart"), style: .plain, target: self, action: #selector(buttonTapped))
            ], representativeItem: nil)
        ]*/
        
        
        let menu = UIMenu(title: "", children: [
            UIAction(title : "Düzenle", image: UIImage(systemName: "eraser")) { _ in
                
            },
            UIAction(title : "Paylaş", image: UIImage(systemName: "eraser")) { _ in
                
            },
            UIAction(title : "Sil", image: UIImage(systemName: "eraser")) { _ in
                
            },
            UIAction(title : "Düzenle", image: UIImage(systemName: "eraser")) { _ in
                
            },
        ])
        
        let menuButton = UIBarButtonItem(title: "", image: UIImage(systemName: "ellipsis"), menu: menu)
        
        navigationItem.trailingItemGroups = [UIBarButtonItemGroup(barButtonItems: [menuButton,
                                                                                   UIBarButtonItem(image: UIImage(systemName: "trash"), style: .plain, target: self, action: #selector(buttonTapped)),
                                                                                   UIBarButtonItem(image: UIImage(systemName: "heart"), style: .plain, target: self, action: #selector(buttonTapped))], representativeItem: nil)]
        
        
    }
    
    @objc func buttonTapped() {
    
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.destination is SecondVC {
            (segue.destination as? SecondVC)?.user = User(name: "Sefa", lastName: "Ayçiçek")
        }
    }
    
    @IBAction func openSecondVC(_ sender: Any) {
        /*let storyboard = UIStoryboard(name: "Main", bundle: Bundle.main)
        if let viewController = storyboard.instantiateViewController(withIdentifier: "SecondVC") as? SecondVC {
            viewController.user = User(name: "Sefa", lastName: "Ayçiçek")
            self.present(viewController, animated: true, completion: nil)
        }*/
        
        let vc = TurkcellStoryboard.product.viewController(viewControllerClass: SecondVC.self)
        vc.user = User(name: "Sefa", lastName: "Ayçiçek")
        self.present(vc, animated: true, completion: nil)
    }
    
    func openBlackForm() {
        /*let storyboard = UIStoryboard(name: "Main", bundle: Bundle.main)
        if let viewController = storyboard.instantiateViewController(withIdentifier: "SecondVC") as? SecondVC {
            viewController.user = User(name: "Sefa", lastName: "Ayçiçek")
            self.navigationController?.pushViewController(viewController, animated: true)
        }*/
        
      
        let vc = TurkcellStoryboard.product.viewController(viewControllerClass: SecondVC.self)
        vc.user = User(name: "Sefa", lastName: "Ayçiçek")
        self.navigationController?.pushViewController(vc, animated: true)
    }
}

enum TurkcellStoryboard : String {
    case main = "Main"
    case product = "Products"
    
    var instance : UIStoryboard {
        return UIStoryboard(name: self.rawValue, bundle: Bundle.main)
    }
    
    func viewController<T : UIViewController>(viewControllerClass : T.Type) -> T {
        let storyboardId = viewControllerClass.storyboardId
        guard let viewController = self.instance.instantiateViewController(withIdentifier: storyboardId) as? T else {
            fatalError("viewcontroller not found : \(storyboardId)")
        }
        return viewController
    }
}

extension UIViewController {
    class var storyboardId : String {
        return "\(self)"
    }
}
