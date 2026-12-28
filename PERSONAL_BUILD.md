# Personal KeePassium build (Dana Weick)

This fork unlocks all Pro/Premium features for personal use and signs under
Dana’s Apple Developer team with non–App Store bundle IDs.

Upstream already documents that building a personal premium binary is allowed;
please don’t request premium support for personal builds.

## What to open / run

1. Open **`KeePassium.xcworkspace`** (not the lone `.xcodeproj`) in Xcode.
2. Select the shared scheme **`KeePassium Pro`**.
3. Choose your iPhone (or a Mac Catalyst destination) and Run.

Swift Package dependencies (YubiKit, Zxcvbn) resolve automatically on first
build. There are no git submodules. `scripts/generate-password-rules.swift` is
optional tooling, not required to build.

## Identifiers (from `Config/Personal.xcconfig`)

| Item | Value |
|------|--------|
| Development Team | `QTKBTN3687` |
| Main app | `com.danaweick.keepassium` |
| AutoFill extension | `com.danaweick.keepassium.autofill` |
| AutoFill Confirmation | `com.danaweick.keepassium.autofillconfirmation` |
| KeePassiumLib | `com.danaweick.keepassium.KeePassiumLib` |
| MacUtils | `com.danaweick.keepassium.MacUtils` |
| App Group | `group.com.danaweick.keepassium` |
| iCloud container | `iCloud.com.danaweick.keepassium` |
| URL scheme | `keepassium.dana` |

To change team or prefix later, edit **`Config/Personal.xcconfig`** only.

## One-time Apple Developer / Xcode setup

In [developer.apple.com](https://developer.apple.com/account) → Identifiers
(with Automatic Signing, Xcode can create most of these when you first build):

1. **App IDs** for the three products above (main + both extensions).
2. **App Group** `group.com.danaweick.keepassium`, enabled on all three App IDs.
3. On the main App ID and AutoFill App ID, enable:
   - AutoFill Credential Provider
   - App Groups
   - iCloud (Cloud Documents) with container `iCloud.com.danaweick.keepassium`
   - Keychain Sharing (optional; group suffix `com.danaweick.keepassium.SharedItems`)
   - Associated Domains (optional)
   - NFC Tag Reading (main app / YubiKey NFC)
4. In Xcode: target **KeePassium Pro** → Signing & Capabilities → Team
   **QTKBTN3687**, **Automatically manage signing** on.
5. Install on device: trust the developer certificate on the iPhone if prompted
   (Settings → General → VPN & Device Management).
6. Enable AutoFill: Settings → Passwords → Password Options → turn on AutoFill
   and select this KeePassium build (not the App Store one).

### Mac (Mac Catalyst)

Same scheme works with a Mac destination. Ensure the Mac is signed into the
same Apple ID / team and that Catalyst signing succeeds for the app +
extensions.

## How Premium is unlocked

- Scheme/target **KeePassium Pro** compiles with `PREPAID_VERSION` (upstream’s
  paid SKU path).
- This fork forces `BusinessModel.type = .prepaid` and makes
  `PremiumManager` treat prepaid as fully subscribed (lifetime Pro), so
  multi-DB, Quick AutoFill, TOTP-adjacent Pro gates, YubiKey, password audit,
  business clouds, linked DBs, creative AutoFill, etc. stay available with no
  App Store receipt checks, paywalls, or upgrade prompts.
- Face ID / Touch ID and TOTP viewing were already available without IAP;
  encryption and database security are unchanged.

## Cloud OAuth note

Built-in Dropbox / OneDrive / Google Drive OAuth clients are upstream’s.
With a new bundle ID and URL scheme they may refuse login until you register
your own OAuth apps (or use Files / iCloud Drive sync instead).
