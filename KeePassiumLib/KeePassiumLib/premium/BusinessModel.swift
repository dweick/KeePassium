//  KeePassium Password Manager
//  Copyright © 2018-2025 KeePassium Labs <info@keepassium.com>
//
//  This program is free software: you can redistribute it and/or modify it
//  under the terms of the GNU General Public License version 3 as published
//  by the Free Software Foundation: https://www.gnu.org/licenses/).
//  For commercial licensing, please contact the author.

import Foundation

public enum BusinessModel {

    /// Personal fork (dweick/KeePassium): default to prepaid so Pro features stay unlocked
    /// even if `PremiumManager` is touched before `AppDelegate` / AutoFill sets the model.
    public static var type: BusinessModel = .prepaid

    public static var isIntuneEdition = false

    case freemium
    case prepaid
}
