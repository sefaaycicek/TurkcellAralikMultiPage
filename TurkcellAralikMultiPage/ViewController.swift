//
//  ViewController.swift
//  TurkcellAralikMultiPage
//
//  Created by Sefa Aycicek on 9.12.2025.
//

import UIKit

// Modal
// Navigation
// Tabbar

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.destination is SecondVC {
            (segue.destination as? SecondVC)?.user = User(name: "Sefa", lastName: "Ayçiçek")
        }
    }
    
    @IBAction func openSecondVC(_ sender: Any) {
        let storyboard = UIStoryboard(name: "Main", bundle: Bundle.main)
        if let viewController = storyboard.instantiateViewController(withIdentifier: "SecondVC") as? SecondVC {
            viewController.user = User(name: "Sefa", lastName: "Ayçiçek")
            self.present(viewController, animated: true, completion: nil)
        }
    }
}

