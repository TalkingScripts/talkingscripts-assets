// Generated from the Talking Scripts design system (tokens.json v1, 2026-12-12).
// Do not edit: change the design system, mirror its tokens.json here, run design-tokens/generate.mjs.

package com.talkingscripts.android.ui.theme

import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp

object TSDesignTokens {
    /** Role colours in light. Pair with [Dark]; use roles, not the scales. */
    object Light {
        val surfaceCanvas = Color(0xFFF2F2F7)
        val surfaceRaised = Color(0xFFFFFFFF)
        val surfacePlain = Color(0xFFFFFFFF)
        val surfaceSunken = Color(0xFFE5E5EA)
        val surfaceInverse = Color(0xFF1C1C1E)
        val surfacePaper = Color(0xFFFFFFFF)
        val scrim = Color(0x66000000)
        val fillNeutral = Color(0xFFF2F2F7)
        val fillBrand = Color(0xFF6664B8)
        val fillBrandPressed = Color(0xFF5854A3)
        val fillBrandSubtle = Color(0xFFDBD9F0)
        val fillHover = Color(0xFFEDECF7)
        val fillDisabled = Color(0xFFDBD9F0)
        val fillSuccessSubtle = Color(0xFFD0FAE5)
        val fillWarningSubtle = Color(0xFFFFFBEA)
        val fillDangerSubtle = Color(0xFFFCF5F5)
        val textPrimary = Color(0xFF000000)
        val textSecondary = Color(0xFF6C6C70)
        val textTertiary = Color(0xFF8E8E93)
        val textDisabled = Color(0xFFAEAEB2)
        val textOnBrand = Color(0xFFFFFFFF)
        val textBrand = Color(0xFF6664B8)
        val textSuccess = Color(0xFF00704A)
        val textWarning = Color(0xFF7A4D00)
        val textDanger = Color(0xFFD70C04)
        val textPaper = Color(0xFF000000)
        val borderDefault = Color(0xFFD1D1D6)
        val borderFocus = Color(0xFF6664B8)
        val signalSuccess = Color(0xFF009966)
        val signalWarning = Color(0xFFF6BC2A)
        val signalDanger = Color(0xFFD70C04)
        val highlightLine = Color(0x66FFD60A)
        val paperWatermark = Color(0x26000000)
        val brandPrimary = Color(0xFF6664B8)
        val brandSecondary = Color(0xFF9B71C1)
        val docScript = Color(0xFF9B71C1)
        val docSide = Color(0xFF86C0C9)
        val docCallSheet = Color(0xFFF6BC2A)
        val docSchedule = Color(0xFF5B9BD5)
        val accentTeal = Color(0xFF4DBDB8)
        val accentTealStrong = Color(0xFF1E7A6C)
        val paywallSurface = Color(0xFFFDFBF4)
        val promoSurface = Color(0xFFFAF3E0)
        val promoBorder = Color(0xFFEBDDB8)
        val promoAccent = Color(0xFFC8912C)
        val promoText = Color(0xFF6B4A12)
        val siteNight = Color(0xFF0E0B16)
        val siteBlack = Color(0xFF000000)
        val siteTint = Color(0xFFEDECF7)
        val siteText = Color(0xFFFFFFFF)
        val siteTextSecondary = Color(0xD1FFFFFF)
        val siteTextTertiary = Color(0xA6FFFFFF)
        val siteAccent = Color(0xFFABA8D5)
        val siteNav = Color(0x9E46438A)
    }

    /** Role colours in dark. */
    object Dark {
        val surfaceCanvas = Color(0xFF1C1C1E)
        val surfaceRaised = Color(0xFF2C2C2E)
        val surfacePlain = Color(0xFF1C1C1E)
        val surfaceSunken = Color(0xFF3A3A3C)
        val surfaceInverse = Color(0xFFF2F2F7)
        val surfacePaper = Color(0xFFFFFFFF)
        val scrim = Color(0x99000000)
        val fillNeutral = Color(0xFF2C2C2E)
        val fillBrand = Color(0xFF6664B8)
        val fillBrandPressed = Color(0xFF5854A3)
        val fillBrandSubtle = Color(0xFF3D3A5C)
        val fillHover = Color(0xFF3A3A3C)
        val fillDisabled = Color(0xFF3A3A3C)
        val fillSuccessSubtle = Color(0xFF1A2E1A)
        val fillWarningSubtle = Color(0xFF2E2A1A)
        val fillDangerSubtle = Color(0xFF2E1A1A)
        val textPrimary = Color(0xFFFFFFFF)
        val textSecondary = Color(0xFF98989F)
        val textTertiary = Color(0xFF8E8E93)
        val textDisabled = Color(0xFF636366)
        val textOnBrand = Color(0xFFFFFFFF)
        val textBrand = Color(0xFFABA8D5)
        val textSuccess = Color(0xFF55C959)
        val textWarning = Color(0xFFFFA500)
        val textDanger = Color(0xFFFF6961)
        val textPaper = Color(0xFF000000)
        val borderDefault = Color(0xFF3A3A3C)
        val borderFocus = Color(0xFFABA8D5)
        val signalSuccess = Color(0xFF55C959)
        val signalWarning = Color(0xFFFFA500)
        val signalDanger = Color(0xFFFF3B30)
        val highlightLine = Color(0x66FFD60A)
        val paperWatermark = Color(0x26000000)
        val brandPrimary = Color(0xFF6664B8)
        val brandSecondary = Color(0xFF9B71C1)
        val docScript = Color(0xFF9B71C1)
        val docSide = Color(0xFF86C0C9)
        val docCallSheet = Color(0xFFF6BC2A)
        val docSchedule = Color(0xFF5B9BD5)
        val accentTeal = Color(0xFF4DBDB8)
        val accentTealStrong = Color(0xFF1E7A6C)
        val paywallSurface = Color(0xFF1C1C1E)
        val promoSurface = Color(0xFF2C2C2E)
        val promoBorder = Color(0x66C8912C)
        val promoAccent = Color(0xFFC8912C)
        val promoText = Color(0xFFE8B84B)
        val siteNight = Color(0xFF0E0B16)
        val siteBlack = Color(0xFF000000)
        val siteTint = Color(0xFFEDECF7)
        val siteText = Color(0xFFFFFFFF)
        val siteTextSecondary = Color(0xD1FFFFFF)
        val siteTextTertiary = Color(0xA6FFFFFF)
        val siteAccent = Color(0xFFABA8D5)
        val siteNav = Color(0x9E46438A)
    }

    /** The scales every role points at. For charts and illustrations only. */
    object Scale {
        val purple50 = Color(0xFFEDECF7)
        val purple100 = Color(0xFFDBD9F0)
        val purple200 = Color(0xFFC8C6E3)
        val purple300 = Color(0xFFABA8D5)
        val purple400 = Color(0xFF8E8AC7)
        val purple500 = Color(0xFF6664B8)
        val purple600 = Color(0xFF5854A3)
        val purple700 = Color(0xFF46438A)
        val purple800 = Color(0xFF3D3A5C)
        val purple900 = Color(0xFF242158)
        val lilac500 = Color(0xFF9B71C1)
        val gold500 = Color(0xFFF6BC2A)
        val gold700 = Color(0xFF7A4D00)
        val orange400 = Color(0xFFFFA500)
        val grey0 = Color(0xFFFFFFFF)
        val grey50 = Color(0xFFF2F2F7)
        val grey100 = Color(0xFFE5E5EA)
        val grey200 = Color(0xFFD1D1D6)
        val grey300 = Color(0xFFC6C6C8)
        val grey400 = Color(0xFFAEAEB2)
        val grey450 = Color(0xFF98989F)
        val grey500 = Color(0xFF8E8E93)
        val grey600 = Color(0xFF6C6C70)
        val grey650 = Color(0xFF636366)
        val grey700 = Color(0xFF48484A)
        val grey750 = Color(0xFF3A3A3C)
        val grey800 = Color(0xFF2C2C2E)
        val grey900 = Color(0xFF1C1C1E)
        val grey1000 = Color(0xFF000000)
        val night950 = Color(0xFF0E0B16)
        val green50 = Color(0xFFD0FAE5)
        val green400 = Color(0xFF55C959)
        val green600 = Color(0xFF009966)
        val green700 = Color(0xFF00704A)
        val green950 = Color(0xFF1A2E1A)
        val amber50 = Color(0xFFFFFBEA)
        val amber950 = Color(0xFF2E2A1A)
        val red50 = Color(0xFFFCF5F5)
        val red300 = Color(0xFFFF6961)
        val red400 = Color(0xFFFF3B30)
        val red600 = Color(0xFFD70C04)
        val red950 = Color(0xFF2E1A1A)
        val teal300 = Color(0xFF86C0C9)
        val teal500 = Color(0xFF4DBDB8)
        val teal700 = Color(0xFF1E7A6C)
        val blue400 = Color(0xFF5B9BD5)
        val cream50 = Color(0xFFFDFBF4)
        val cream100 = Color(0xFFFAF3E0)
        val cream300 = Color(0xFFEBDDB8)
        val brass500 = Color(0xFFC8912C)
        val brass300 = Color(0xFFE8B84B)
        val brass800 = Color(0xFF6B4A12)
    }

    object Spacing {
        val s1 = 4.dp
        val s2 = 8.dp
        val s3 = 12.dp
        val s4 = 16.dp
        val s5 = 20.dp
        val s6 = 24.dp
        val s8 = 32.dp
        val s10 = 40.dp
        val s12 = 48.dp
        val s16 = 64.dp
    }

    object Radius {
        val xs = 4.dp
        val sm = 8.dp
        val md = 12.dp
        val lg = 16.dp
        val xl = 20.dp
        val full = 9999.dp
    }

    object Size {
        val controlMobile = 50.dp
        val controlWeb = 36.dp
        val controlWebSm = 32.dp
        val controlWebLg = 44.dp
        val touchMin = 44.dp
        val rowIcon = 40.dp
        val avatarLg = 100.dp
        val tabBar = 49.dp
    }

    /** Type styles: size, line height and weight. Display = Barlow Condensed (res/font), text = the system face. */
    data class TextStyle(val size: Float, val lineHeight: Float, val weight: FontWeight, val display: Boolean, val monospace: Boolean)

    object Text {
        val displayXl = TextStyle(56f, 60f, FontWeight.Bold, display = true, monospace = false)
        val displayLg = TextStyle(34f, 38f, FontWeight.Bold, display = true, monospace = false)
        val displayMd = TextStyle(20f, 24f, FontWeight.Bold, display = true, monospace = false)
        val titleLg = TextStyle(28f, 34f, FontWeight.SemiBold, display = false, monospace = false)
        val titleMd = TextStyle(24f, 30f, FontWeight.SemiBold, display = false, monospace = false)
        val titleSm = TextStyle(18f, 24f, FontWeight.SemiBold, display = false, monospace = false)
        val headline = TextStyle(17f, 22f, FontWeight.SemiBold, display = false, monospace = false)
        val bodyLg = TextStyle(16f, 24f, FontWeight.Normal, display = false, monospace = false)
        val body = TextStyle(14f, 20f, FontWeight.Normal, display = false, monospace = false)
        val label = TextStyle(14f, 20f, FontWeight.Medium, display = false, monospace = false)
        val caption = TextStyle(12f, 16f, FontWeight.Normal, display = false, monospace = false)
        val badge = TextStyle(12f, 16f, FontWeight.Medium, display = false, monospace = false)
        val overline = TextStyle(11f, 16f, FontWeight.SemiBold, display = false, monospace = false)
        val micro = TextStyle(10f, 14f, FontWeight.Medium, display = false, monospace = false)
        val code = TextStyle(13f, 20f, FontWeight.Normal, display = false, monospace = true)
        val screenplay = TextStyle(12f, 16f, FontWeight.Normal, display = false, monospace = true)
    }
}
