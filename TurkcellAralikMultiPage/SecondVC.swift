//
//  SecondVC.swift
//  TurkcellAralikMultiPage
//
//  Created by Sefa Aycicek on 9.12.2025.
//

import UIKit

class SecondVC: UIViewController {
    
    var user : User? = nil

    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        let allControllers = self.navigationController?.viewControllers
    }
    
    
    @IBAction func logOutButton(_ sender: Any) {
        self.tabBarController?.dismiss(animated: true)
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
    }
    
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
    }
    
    @IBAction func backButtonTapped(_ sender: Any) {
        // Modal ile açılan ekran.
        self.dismiss(animated: true)
        /*
        self.dismiss(animated: true, completion: {
            
        })*/
        
    }
    
   
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
