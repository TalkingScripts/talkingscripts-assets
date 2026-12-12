// Generated from the Talking Scripts design system (tokens.json v1, 2026-12-12).
// Do not edit: change the design system, mirror its tokens.json here, run design-tokens/generate.mjs.

import SwiftUI
import UIKit

public enum TSDesignTokens {
    /// Role colours: each switches with the system appearance. Use these, not the scales.
    public enum Role {
        /// The page behind grouped content: settings, lists of cards, Studio Web and admin pages.
        public static let surfaceCanvas = SwiftUI.Color(tsLight: 0xF2F2F7, dark: 0x1C1C1E)
        /// Cards, grouped rows, dialogs, sheets, menus, and web fields. Sits on surface-canvas.
        public static let surfaceRaised = SwiftUI.Color(tsLight: 0xFFFFFF, dark: 0x2C2C2E)
        /// A full-screen page with no cards (the Home list, the reader), and the tab and navigation bars.
        public static let surfacePlain = SwiftUI.Color(tsLight: 0xFFFFFF, dark: 0x1C1C1E)
        /// Wells and tracks: segmented-control track, progress track, switch off, the secondary capsule.
        public static let surfaceSunken = SwiftUI.Color(tsLight: 0xE5E5EA, dark: 0x3A3A3C)
        /// Tooltips and the mobile toast.
        public static let surfaceInverse = SwiftUI.Color(tsLight: 0x1C1C1E, dark: 0xF2F2F7)
        /// The script page. White in both themes: a script always reads as paper.
        public static let surfacePaper = SwiftUI.Color(tsLight: 0xFFFFFF, dark: 0xFFFFFF)
        /// Behind dialogs, sheets and the loading overlay.
        public static let scrim = SwiftUI.Color(tsLight: 0x000000, lightAlpha: 0.40, dark: 0x000000, darkAlpha: 0.60)
        /// Rows, fields and chips at rest on surface-plain: the Home script row, the iOS login field.
        public static let fillNeutral = SwiftUI.Color(tsLight: 0xF2F2F7, dark: 0x2C2C2E)
        /// Primary buttons, selected chips and segments, switches on, progress, the import button.
        public static let fillBrand = SwiftUI.Color(tsLight: 0x6664B8, dark: 0x6664B8)
        /// fill-brand while pressed (with the 0.97 press scale on mobile).
        public static let fillBrandPressed = SwiftUI.Color(tsLight: 0x5854A3, dark: 0x5854A3)
        /// Selected without shouting: the current script row, a selected menu item or list row.
        public static let fillBrandSubtle = SwiftUI.Color(tsLight: 0xDBD9F0, dark: 0x3D3A5C)
        /// Hover on web rows, menu items and secondary buttons.
        public static let fillHover = SwiftUI.Color(tsLight: 0xEDECF7, dark: 0x3A3A3C)
        /// A disabled primary button.
        public static let fillDisabled = SwiftUI.Color(tsLight: 0xDBD9F0, dark: 0x3A3A3C)
        /// Success notices and pills.
        public static let fillSuccessSubtle = SwiftUI.Color(tsLight: 0xD0FAE5, dark: 0x1A2E1A)
        /// Warning notices and pills (offline, expiring).
        public static let fillWarningSubtle = SwiftUI.Color(tsLight: 0xFFFBEA, dark: 0x2E2A1A)
        /// Danger notices and pills, and the destructive web button.
        public static let fillDangerSubtle = SwiftUI.Color(tsLight: 0xFCF5F5, dark: 0x2E1A1A)
        /// Body copy and titles on every surface and fill.
        public static let textPrimary = SwiftUI.Color(tsLight: 0x000000, dark: 0xFFFFFF)
        /// Supporting copy, metadata, section headers. On surface-canvas, surface-raised, surface-plain and fill-neutral; not on surface-sunken (use text-primary there).
        public static let textSecondary = SwiftUI.Color(tsLight: 0x6C6C70, dark: 0x98989F)
        /// Placeholders, empty-state icons and resting tab icons. Not for words people must read (3.3:1 on white).
        public static let textTertiary = SwiftUI.Color(tsLight: 0x8E8E93, dark: 0x8E8E93)
        /// Disabled labels. Exempt from contrast, never used for anything live.
        public static let textDisabled = SwiftUI.Color(tsLight: 0xAEAEB2, dark: 0x636366)
        /// Words and icons on fill-brand and on the brand gradient.
        public static let textOnBrand = SwiftUI.Color(tsLight: 0xFFFFFF, dark: 0xFFFFFF)
        /// Links, text buttons, active tab labels and selected icons. Words on surface-canvas, surface-raised, surface-plain and fill-neutral; on fill-brand-subtle use it for icons only (3.7:1) and set words in text-primary.
        public static let textBrand = SwiftUI.Color(tsLight: 0x6664B8, dark: 0xABA8D5)
        /// Success words. On surfaces and fill-success-subtle.
        public static let textSuccess = SwiftUI.Color(tsLight: 0x00704A, dark: 0x55C959)
        /// Warning words. On surfaces and fill-warning-subtle.
        public static let textWarning = SwiftUI.Color(tsLight: 0x7A4D00, dark: 0xFFA500)
        /// Error words and destructive text buttons. On surfaces and fill-danger-subtle.
        public static let textDanger = SwiftUI.Color(tsLight: 0xD70C04, dark: 0xFF6961)
        /// Script text on surface-paper.
        public static let textPaper = SwiftUI.Color(tsLight: 0x000000, dark: 0x000000)
        /// Hairlines: card edges on web, dividers, field borders at rest.
        public static let borderDefault = SwiftUI.Color(tsLight: 0xD1D1D6, dark: 0x3A3A3C)
        /// Focus rings and the focused field border (2px).
        public static let borderFocus = SwiftUI.Color(tsLight: 0x6664B8, dark: 0xABA8D5)
        /// Success icons and dots (Active, Distributed, Saved).
        public static let signalSuccess = SwiftUI.Color(tsLight: 0x009966, dark: 0x55C959)
        /// Warning dots and icons (Draft, Invited, expiring soon). The brand's Call Sheet gold, kept exact: 1.7:1 on white, so it is a dot or icon beside a word, never the only signal and never words.
        public static let signalWarning = SwiftUI.Color(tsLight: 0xF6BC2A, dark: 0xFFA500)
        /// Danger icons and dots (Suspended, failed, expiring today).
        public static let signalDanger = SwiftUI.Color(tsLight: 0xD70C04, dark: 0xFF3B30)
        /// The line being read, on surface-paper.
        public static let highlightLine = SwiftUI.Color(tsLight: 0xFFD60A, lightAlpha: 0.40, dark: 0xFFD60A, darkAlpha: 0.40)
        /// The Studio watermark across the script page.
        public static let paperWatermark = SwiftUI.Color(tsLight: 0x000000, lightAlpha: 0.15, dark: 0x000000, darkAlpha: 0.15)
        /// The brand purple for marks and the gradient's start. Constant across themes.
        public static let brandPrimary = SwiftUI.Color(tsLight: 0x6664B8, dark: 0x6664B8)
        /// The brand gradient's far end. Constant across themes.
        public static let brandSecondary = SwiftUI.Color(tsLight: 0x9B71C1, dark: 0x9B71C1)
        /// Script: the document's icon, badge dot and badge tint.
        public static let docScript = SwiftUI.Color(tsLight: 0x9B71C1, dark: 0x9B71C1)
        /// Side: the document's icon, badge dot and badge tint.
        public static let docSide = SwiftUI.Color(tsLight: 0x86C0C9, dark: 0x86C0C9)
        /// Call Sheet: the document's icon, badge dot and badge tint.
        public static let docCallSheet = SwiftUI.Color(tsLight: 0xF6BC2A, dark: 0xF6BC2A)
        /// Schedule: the document's icon, badge dot and badge tint.
        public static let docSchedule = SwiftUI.Color(tsLight: 0x5B9BD5, dark: 0x5B9BD5)
        /// Smart casting only (Studio Web): its panel edge and icon.
        public static let accentTeal = SwiftUI.Color(tsLight: 0x4DBDB8, dark: 0x4DBDB8)
        /// Smart casting only: the Smart cast button fill, with text-on-brand.
        public static let accentTealStrong = SwiftUI.Color(tsLight: 0x1E7A6C, dark: 0x1E7A6C)
        /// The Personal paywall page.
        public static let paywallSurface = SwiftUI.Color(tsLight: 0xFDFBF4, dark: 0x1C1C1E)
        /// Promotion banner fill (default).
        public static let promoSurface = SwiftUI.Color(tsLight: 0xFAF3E0, dark: 0x2C2C2E)
        /// Promotion banner border (default).
        public static let promoBorder = SwiftUI.Color(tsLight: 0xEBDDB8, dark: 0xC8912C, darkAlpha: 0.40)
        /// Promotion badge disc (default).
        public static let promoAccent = SwiftUI.Color(tsLight: 0xC8912C, dark: 0xC8912C)
        /// Promotion banner words (default). On promo-surface.
        public static let promoText = SwiftUI.Color(tsLight: 0x6B4A12, dark: 0xE8B84B)
        /// Website: the page, the poster wall, Contact and the footer.
        public static let siteNight = SwiftUI.Color(tsLight: 0x0E0B16, dark: 0x0E0B16)
        /// Website: Talking Scripts Studio and About. True black, so the purple glow and the black-and-white photo read.
        public static let siteBlack = SwiftUI.Color(tsLight: 0x000000, dark: 0x000000)
        /// Website: Try it out, behind the ribbon.
        public static let siteTint = SwiftUI.Color(tsLight: 0xEDECF7, dark: 0xEDECF7)
        /// Website: headlines and words on night, black, photos and brand fills.
        public static let siteText = SwiftUI.Color(tsLight: 0xFFFFFF, dark: 0xFFFFFF)
        /// Website: body copy and menu links on dark (82% white). Passes 4.5:1 on night and black.
        public static let siteTextSecondary = SwiftUI.Color(tsLight: 0xFFFFFF, lightAlpha: 0.82, dark: 0xFFFFFF, darkAlpha: 0.82)
        /// Website: labels, captions and footer links on dark (65% white). Passes 4.5:1 on night and black.
        public static let siteTextTertiary = SwiftUI.Color(tsLight: 0xFFFFFF, lightAlpha: 0.65, dark: 0xFFFFFF, darkAlpha: 0.65)
        /// Website: eyebrows, quote labels and ticks on dark.
        public static let siteAccent = SwiftUI.Color(tsLight: 0xABA8D5, dark: 0xABA8D5)
        /// Website: the menu bar once the page scrolls, as frosted glass (purple-700 at 62%, blurred 16).
        public static let siteNav = SwiftUI.Color(tsLight: 0x46438A, lightAlpha: 0.62, dark: 0x46438A, darkAlpha: 0.62)
    }

    /// The scales every role points at. For charts and illustrations only.
    public enum Scale {
        public static let purple50 = SwiftUI.Color(tsLight: 0xEDECF7, dark: 0xEDECF7)
        public static let purple100 = SwiftUI.Color(tsLight: 0xDBD9F0, dark: 0xDBD9F0)
        public static let purple200 = SwiftUI.Color(tsLight: 0xC8C6E3, dark: 0xC8C6E3)
        public static let purple300 = SwiftUI.Color(tsLight: 0xABA8D5, dark: 0xABA8D5)
        public static let purple400 = SwiftUI.Color(tsLight: 0x8E8AC7, dark: 0x8E8AC7)
        public static let purple500 = SwiftUI.Color(tsLight: 0x6664B8, dark: 0x6664B8)
        public static let purple600 = SwiftUI.Color(tsLight: 0x5854A3, dark: 0x5854A3)
        public static let purple700 = SwiftUI.Color(tsLight: 0x46438A, dark: 0x46438A)
        public static let purple800 = SwiftUI.Color(tsLight: 0x3D3A5C, dark: 0x3D3A5C)
        public static let purple900 = SwiftUI.Color(tsLight: 0x242158, dark: 0x242158)
        public static let lilac500 = SwiftUI.Color(tsLight: 0x9B71C1, dark: 0x9B71C1)
        public static let gold500 = SwiftUI.Color(tsLight: 0xF6BC2A, dark: 0xF6BC2A)
        public static let gold700 = SwiftUI.Color(tsLight: 0x7A4D00, dark: 0x7A4D00)
        public static let orange400 = SwiftUI.Color(tsLight: 0xFFA500, dark: 0xFFA500)
        public static let grey0 = SwiftUI.Color(tsLight: 0xFFFFFF, dark: 0xFFFFFF)
        public static let grey50 = SwiftUI.Color(tsLight: 0xF2F2F7, dark: 0xF2F2F7)
        public static let grey100 = SwiftUI.Color(tsLight: 0xE5E5EA, dark: 0xE5E5EA)
        public static let grey200 = SwiftUI.Color(tsLight: 0xD1D1D6, dark: 0xD1D1D6)
        public static let grey300 = SwiftUI.Color(tsLight: 0xC6C6C8, dark: 0xC6C6C8)
        public static let grey400 = SwiftUI.Color(tsLight: 0xAEAEB2, dark: 0xAEAEB2)
        public static let grey450 = SwiftUI.Color(tsLight: 0x98989F, dark: 0x98989F)
        public static let grey500 = SwiftUI.Color(tsLight: 0x8E8E93, dark: 0x8E8E93)
        public static let grey600 = SwiftUI.Color(tsLight: 0x6C6C70, dark: 0x6C6C70)
        public static let grey650 = SwiftUI.Color(tsLight: 0x636366, dark: 0x636366)
        public static let grey700 = SwiftUI.Color(tsLight: 0x48484A, dark: 0x48484A)
        public static let grey750 = SwiftUI.Color(tsLight: 0x3A3A3C, dark: 0x3A3A3C)
        public static let grey800 = SwiftUI.Color(tsLight: 0x2C2C2E, dark: 0x2C2C2E)
        public static let grey900 = SwiftUI.Color(tsLight: 0x1C1C1E, dark: 0x1C1C1E)
        public static let grey1000 = SwiftUI.Color(tsLight: 0x000000, dark: 0x000000)
        public static let night950 = SwiftUI.Color(tsLight: 0x0E0B16, dark: 0x0E0B16)
        public static let green50 = SwiftUI.Color(tsLight: 0xD0FAE5, dark: 0xD0FAE5)
        public static let green400 = SwiftUI.Color(tsLight: 0x55C959, dark: 0x55C959)
        public static let green600 = SwiftUI.Color(tsLight: 0x009966, dark: 0x009966)
        public static let green700 = SwiftUI.Color(tsLight: 0x00704A, dark: 0x00704A)
        public static let green950 = SwiftUI.Color(tsLight: 0x1A2E1A, dark: 0x1A2E1A)
        public static let amber50 = SwiftUI.Color(tsLight: 0xFFFBEA, dark: 0xFFFBEA)
        public static let amber950 = SwiftUI.Color(tsLight: 0x2E2A1A, dark: 0x2E2A1A)
        public static let red50 = SwiftUI.Color(tsLight: 0xFCF5F5, dark: 0xFCF5F5)
        public static let red300 = SwiftUI.Color(tsLight: 0xFF6961, dark: 0xFF6961)
        public static let red400 = SwiftUI.Color(tsLight: 0xFF3B30, dark: 0xFF3B30)
        public static let red600 = SwiftUI.Color(tsLight: 0xD70C04, dark: 0xD70C04)
        public static let red950 = SwiftUI.Color(tsLight: 0x2E1A1A, dark: 0x2E1A1A)
        public static let teal300 = SwiftUI.Color(tsLight: 0x86C0C9, dark: 0x86C0C9)
        public static let teal500 = SwiftUI.Color(tsLight: 0x4DBDB8, dark: 0x4DBDB8)
        public static let teal700 = SwiftUI.Color(tsLight: 0x1E7A6C, dark: 0x1E7A6C)
        public static let blue400 = SwiftUI.Color(tsLight: 0x5B9BD5, dark: 0x5B9BD5)
        public static let cream50 = SwiftUI.Color(tsLight: 0xFDFBF4, dark: 0xFDFBF4)
        public static let cream100 = SwiftUI.Color(tsLight: 0xFAF3E0, dark: 0xFAF3E0)
        public static let cream300 = SwiftUI.Color(tsLight: 0xEBDDB8, dark: 0xEBDDB8)
        public static let brass500 = SwiftUI.Color(tsLight: 0xC8912C, dark: 0xC8912C)
        public static let brass300 = SwiftUI.Color(tsLight: 0xE8B84B, dark: 0xE8B84B)
        public static let brass800 = SwiftUI.Color(tsLight: 0x6B4A12, dark: 0x6B4A12)
    }

    public enum Spacing {
        public static let s1: CGFloat = 4
        public static let s2: CGFloat = 8
        public static let s3: CGFloat = 12
        public static let s4: CGFloat = 16
        public static let s5: CGFloat = 20
        public static let s6: CGFloat = 24
        public static let s8: CGFloat = 32
        public static let s10: CGFloat = 40
        public static let s12: CGFloat = 48
        public static let s16: CGFloat = 64
    }

    public enum Radius {
        public static let xs: CGFloat = 4
        public static let sm: CGFloat = 8
        public static let md: CGFloat = 12
        public static let lg: CGFloat = 16
        public static let xl: CGFloat = 20
        public static let full: CGFloat = 9999
    }

    public enum Size {
        public static let controlMobile: CGFloat = 50
        public static let controlWeb: CGFloat = 36
        public static let controlWebSm: CGFloat = 32
        public static let controlWebLg: CGFloat = 44
        public static let touchMin: CGFloat = 44
        public static let rowIcon: CGFloat = 40
        public static let avatarLg: CGFloat = 100
        public static let tabBar: CGFloat = 49
    }

    /// Type styles. Display uses Barlow Condensed (bundle BarlowCondensed-Bold/SemiBold and list them
    /// under UIAppFonts); text uses the system face. Sizes scale with Dynamic Type.
    public struct TextStyle {
        public let size: CGFloat
        public let lineHeight: CGFloat
        public let weight: Font.Weight
        public let display: Bool
        public let monospaced: Bool
        public let relativeTo: Font.TextStyle
        public var font: Font {
            if display { return .custom(weight == .semibold ? "BarlowCondensed-SemiBold" : "BarlowCondensed-Bold", size: size, relativeTo: relativeTo) }
            return .system(size: size, weight: weight, design: monospaced ? .monospaced : .default)
        }
    }

    public enum Text {
        public static let displayXl = TextStyle(size: 56, lineHeight: 60, weight: .bold, display: true, monospaced: false, relativeTo: .largeTitle)
        public static let displayLg = TextStyle(size: 34, lineHeight: 38, weight: .bold, display: true, monospaced: false, relativeTo: .largeTitle)
        public static let displayMd = TextStyle(size: 20, lineHeight: 24, weight: .bold, display: true, monospaced: false, relativeTo: .title2)
        public static let titleLg = TextStyle(size: 28, lineHeight: 34, weight: .semibold, display: false, monospaced: false, relativeTo: .largeTitle)
        public static let titleMd = TextStyle(size: 24, lineHeight: 30, weight: .semibold, display: false, monospaced: false, relativeTo: .title2)
        public static let titleSm = TextStyle(size: 18, lineHeight: 24, weight: .semibold, display: false, monospaced: false, relativeTo: .headline)
        public static let headline = TextStyle(size: 17, lineHeight: 22, weight: .semibold, display: false, monospaced: false, relativeTo: .headline)
        public static let bodyLg = TextStyle(size: 16, lineHeight: 24, weight: .regular, display: false, monospaced: false, relativeTo: .body)
        public static let body = TextStyle(size: 14, lineHeight: 20, weight: .regular, display: false, monospaced: false, relativeTo: .body)
        public static let label = TextStyle(size: 14, lineHeight: 20, weight: .medium, display: false, monospaced: false, relativeTo: .body)
        public static let caption = TextStyle(size: 12, lineHeight: 16, weight: .regular, display: false, monospaced: false, relativeTo: .caption)
        public static let badge = TextStyle(size: 12, lineHeight: 16, weight: .medium, display: false, monospaced: false, relativeTo: .caption)
        public static let overline = TextStyle(size: 11, lineHeight: 16, weight: .semibold, display: false, monospaced: false, relativeTo: .caption)
        public static let micro = TextStyle(size: 10, lineHeight: 14, weight: .medium, display: false, monospaced: false, relativeTo: .caption)
        public static let code = TextStyle(size: 13, lineHeight: 20, weight: .regular, display: false, monospaced: true, relativeTo: .caption)
        public static let screenplay = TextStyle(size: 12, lineHeight: 16, weight: .regular, display: false, monospaced: true, relativeTo: .caption)
    }
}

extension SwiftUI.Color {
    /// A colour that switches with the system appearance.
    init(tsLight light: UInt32, lightAlpha: Double = 1, dark: UInt32, darkAlpha: Double = 1) {
        func ui(_ hex: UInt32, _ alpha: Double) -> UIColor {
            UIColor(red: CGFloat((hex >> 16) & 0xFF) / 255, green: CGFloat((hex >> 8) & 0xFF) / 255, blue: CGFloat(hex & 0xFF) / 255, alpha: alpha)
        }
        self.init(UIColor { $0.userInterfaceStyle == .dark ? ui(dark, darkAlpha) : ui(light, lightAlpha) })
    }
}
