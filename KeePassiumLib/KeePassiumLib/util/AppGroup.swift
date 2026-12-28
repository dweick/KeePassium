//  KeePassium Password Manager
//  Copyright © 2018-2025 KeePassium Labs <info@keepassium.com>
// 
//  This program is free software: you can redistribute it and/or modify it
//  under the terms of the GNU General Public License version 3 as published
//  by the Free Software Foundation: https://www.gnu.org/licenses/).
//  For commercial licensing, please contact the author.

import Foundation

public class AppGroup {
    /// Must match `APP_GROUP_IDENTIFIER` in `Config/Personal.xcconfig` and entitlements.
    public static var id: String = {
        if BusinessModel.isIntuneEdition {
            return "group.com.danaweick.keepassium.intune"
        } else {
            return "group.com.danaweick.keepassium"
        }
    }()

    /// Must match `APP_URL_SCHEME` in `Config/Personal*.xcconfig` / Info.plist.
    public static let appURLScheme: String = {
        if BusinessModel.isIntuneEdition {
            return "keepassium.dana.org"
        }
        switch BusinessModel.type {
        case .freemium:
            return "keepassium.dana.free"
        case .prepaid:
            return "keepassium.dana"
        }
    }()

    public static let launchMainAppURL = URL(string: appURLScheme + "://")!

    public static let upgradeToPremiumURL = URL(string: appURLScheme + "://upgradeToPremium")!

    public static let donateURL = URL(string: appURLScheme + "://donate")!

    public static var isMainApp: Bool {
        return applicationShared != nil
    }

    public static var isAppExtension: Bool {
        return !isMainApp
    }

    public static weak var applicationShared: UIApplication?
}
