//
//  String+Ext.swift
//  Financer
//
//  Created by Rashad on 14.05.26.
//

import Foundation

extension String {
    var replaceComma: String {
        return self.replacingOccurrences(of: ",", with: ".")
    }
}
