//
//  String+Ext.swift
//  MagicApp
//
//  Created by Jonathan Casillas on 26/05/25.
//

import Foundation


extension String {
    
    var localized: String {
            return NSLocalizedString(self, tableName: nil, bundle: Bundle.main, value: "", comment: "")
    }
}
