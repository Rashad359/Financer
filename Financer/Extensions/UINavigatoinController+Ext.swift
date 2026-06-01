//
//  UINavigatoinController+Ext.swift
//  Financer
//
//  Created by Rashad on 14.05.26.
//

import Foundation
import UIKit

extension UINavigationController {
    open override func viewDidLoad() {
        super.viewDidLoad()
        
        interactivePopGestureRecognizer?.delegate = nil
    }
}
