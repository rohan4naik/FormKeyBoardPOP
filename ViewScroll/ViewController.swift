//
//  ViewController.swift
//  ViewScroll
//
//  Created by SDC-USER on 26/09/25.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var scrollView: UIScrollView!
    
    override func viewDidLoad() {
        
        registerForKeyboardNotifications()
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
    }

    func registerForKeyboardNotifications() {
        NotificationCenter.default.addObserver(self, selector: #selector(KeyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(KeyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    
    @objc func KeyboardWillShow(notification: Notification) {
        if let info = notification.userInfo,
           let keyBoardFrameValues = info[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue {
            
            let keyBoardFrame = keyBoardFrameValues.cgRectValue
            let keyBoardSize = keyBoardFrame.size
            
            let contentInsets = UIEdgeInsets(top: 0, left: 0, bottom: keyBoardSize.height, right: 0)
            scrollView.contentInset = contentInsets
        }
    }
    
    
    @objc func KeyboardWillHide(notification: Notification) {
        let contentInsets: UIEdgeInsets = .zero
        scrollView.contentInset = contentInsets
    }
}
