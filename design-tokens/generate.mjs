#!/usr/bin/env node
// Generates each app's token file from tokens.json, the mirror of the Talking Scripts design
// system (https://claude.ai/artifact/H1LtaeNNejbbofsyuqwPqK). No dependencies.
//
//   node design-tokens/generate.mjs            write dist/
//   node design-tokens/generate.mjs --check    exit 1 if dist/ is out of date
//
// Outputs (copy each into its app in that app's own PR):
//   dist/ios/TSDesignTokens.swift      talkingscripts-ios  TalkingScripts/TalkingScriptUI/Colors/
//   dist/android/TSDesignTokens.kt     talkingscripts-android  app/src/main/java/com/talkingscripts/android/ui/theme/
//   dist/web/ts-tokens.css             talkingscripts-web  src/ (import before index.css's @theme)
//   dist/web/ts-tokens.css             talkingscripts-admin  src/app/ (import before globals.css's @theme)
//   dist/web/ts-tokens.css             talkingscripts-marketing-web  src/styles/ (import before global.css)
//   dist/tokens.resolved.json          anything else: every value resolved, per theme

import { readFileSync, writeFileSync, mkdirSync, existsSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const here = dirname(fileURLToPath(import.meta.url));
const tokens = JSON.parse(readFileSync(join(here, 'tokens.json'), 'utf8'));
const check = process.argv.includes('--check');
const header = (c) => `${c} Generated from the Talking Scripts design system (tokens.json v${tokens.version}, ${tokens.meta?.synced ?? 'unsynced'}).\n${c} Do not edit: change the design system, mirror its tokens.json here, run design-tokens/generate.mjs.\n`;

// ---------------------------------------------------------------- resolve
const themes = tokens.color.themes.map((t) => t.id); // ['light', 'dark']
const byName = new Map(tokens.color.tokens.map((t) => [t.name, t]));
function raw(t, theme) {
  if (typeof t.value === 'string') return t.value;
  return t.value[theme] ?? t.value[themes[0]];
}
function resolve(name, theme, depth = 0) {
  if (depth > 16) throw new Error(`alias loop at ${name}`);
  const t = byName.get(name);
  if (!t) throw new Error(`missing colour ${name}`);
  const v = raw(t, theme);
  const m = /^\{(.+)\}$/.exec(v);
  return m ? resolve(m[1], theme, depth + 1) : v.toLowerCase();
}
const isScale = (t) => typeof t.value === 'string';
const roles = tokens.color.tokens.filter((t) => !isScale(t));
const scales = tokens.color.tokens.filter(isScale);
const camel = (s) => s.replace(/[-.](\w)/g, (_, c) => c.toUpperCase());
const pascal = (s) => camel(s).replace(/^\w/, (c) => c.toUpperCase());
const px = (v) => parseFloat(v);
function rgba(hex) {
  const h = hex.replace('#', '');
  const a = h.length === 8 ? parseInt(h.slice(6, 8), 16) : 255;
  return { rgb: h.slice(0, 6).toUpperCase(), a };
}

const resolved = { version: tokens.version, color: {}, spacing: {}, radius: {}, size: {}, shadow: {}, type: tokens.type };
for (const t of tokens.color.tokens) resolved.color[t.name] = Object.fromEntries(themes.map((th) => [th, resolve(t.name, th)]));
for (const k of ['spacing', 'radius', 'size']) for (const t of tokens[k].tokens) resolved[k][t.name] = t.value;
for (const t of tokens.shadow.tokens) resolved.shadow[t.name] = t.value;

// ---------------------------------------------------------------- iOS
function swift() {
  const line = (t) => {
    const l = rgba(resolve(t.name, 'light')), d = rgba(resolve(t.name, 'dark'));
    const la = l.a === 255 ? '' : `, lightAlpha: ${(l.a / 255).toFixed(2)}`;
    const da = d.a === 255 ? '' : `, darkAlpha: ${(d.a / 255).toFixed(2)}`;
    return `        /// ${t.usage}\n        public static let ${camel(t.name)} = SwiftUI.Color(tsLight: 0x${l.rgb}${la}, dark: 0x${d.rgb}${da})`;
  };
  const weights = { 400: '.regular', 500: '.medium', 600: '.semibold', 700: '.bold' };
  const styles = tokens.type.groups.flatMap((g) => g.styles.map((s) => ({ ...s, family: s.family ?? g.family })));
  return `${header('//')}
import SwiftUI
import UIKit

public enum TSDesignTokens {
    /// Role colours: each switches with the system appearance. Use these, not the scales.
    public enum Role {
${roles.map(line).join('\n')}
    }

    /// The scales every role points at. For charts and illustrations only.
    public enum Scale {
${scales.map((t) => { const v = rgba(resolve(t.name, 'light')); return `        public static let ${camel(t.name)} = SwiftUI.Color(tsLight: 0x${v.rgb}, dark: 0x${v.rgb})`; }).join('\n')}
    }

    public enum Spacing {
${tokens.spacing.tokens.map((t) => `        public static let ${camel(t.name.replace('space-', 's'))}: CGFloat = ${px(t.value)}`).join('\n')}
    }

    public enum Radius {
${tokens.radius.tokens.map((t) => `        public static let ${camel(t.name.replace('radius-', ''))}: CGFloat = ${px(t.value)}`).join('\n')}
    }

    public enum Size {
${tokens.size.tokens.map((t) => `        public static let ${camel(t.name)}: CGFloat = ${px(t.value)}`).join('\n')}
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
${styles.map((s) => {
    const rel = px(s.fontSize) >= 28 ? '.largeTitle' : px(s.fontSize) >= 20 ? '.title2' : px(s.fontSize) >= 17 ? '.headline' : px(s.fontSize) >= 14 ? '.body' : '.caption';
    return `        public static let ${camel(s.name)} = TextStyle(size: ${px(s.fontSize)}, lineHeight: ${px(s.lineHeight)}, weight: ${weights[s.fontWeight]}, display: ${s.family === 'display'}, monospaced: ${s.family === 'mono' || s.family === 'script'}, relativeTo: ${rel})`;
  }).join('\n')}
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
`;
}

// ---------------------------------------------------------------- Android
function kotlin() {
  const argb = (hex) => { const { rgb, a } = rgba(hex); return `0x${a.toString(16).toUpperCase().padStart(2, '0')}${rgb}`; };
  const set = (theme) => roles.map((t) => `        val ${camel(t.name)} = Color(${argb(resolve(t.name, theme))})`).join('\n');
  const weights = { 400: 'FontWeight.Normal', 500: 'FontWeight.Medium', 600: 'FontWeight.SemiBold', 700: 'FontWeight.Bold' };
  const styles = tokens.type.groups.flatMap((g) => g.styles.map((s) => ({ ...s, family: s.family ?? g.family })));
  return `${header('//')}
package com.talkingscripts.android.ui.theme

import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp

object TSDesignTokens {
    /** Role colours in light. Pair with [Dark]; use roles, not the scales. */
    object Light {
${set('light')}
    }

    /** Role colours in dark. */
    object Dark {
${set('dark')}
    }

    /** The scales every role points at. For charts and illustrations only. */
    object Scale {
${scales.map((t) => `        val ${camel(t.name)} = Color(${argb(resolve(t.name, 'light'))})`).join('\n')}
    }

    object Spacing {
${tokens.spacing.tokens.map((t) => `        val ${camel(t.name.replace('space-', 's'))} = ${px(t.value)}.dp`).join('\n')}
    }

    object Radius {
${tokens.radius.tokens.map((t) => `        val ${camel(t.name.replace('radius-', ''))} = ${px(t.value)}.dp`).join('\n')}
    }

    object Size {
${tokens.size.tokens.map((t) => `        val ${camel(t.name)} = ${px(t.value)}.dp`).join('\n')}
    }

    /** Type styles: size, line height and weight. Display = Barlow Condensed (res/font), text = the system face. */
    data class TextStyle(val size: Float, val lineHeight: Float, val weight: FontWeight, val display: Boolean, val monospace: Boolean)

    object Text {
${styles.map((s) => `        val ${camel(s.name)} = TextStyle(${px(s.fontSize)}f, ${px(s.lineHeight)}f, ${weights[s.fontWeight]}, display = ${s.family === 'display'}, monospace = ${s.family === 'mono' || s.family === 'script'})`).join('\n')}
    }
}
`;
}

// ---------------------------------------------------------------- web (Studio Web and admin)
function css() {
  const L = [header('/*').replace(/\n\/\//g, '\n *').replace(/\n$/, '') + ' */'];
  L[0] = `/*\n * Generated from the Talking Scripts design system (tokens.json v${tokens.version}, ${tokens.meta?.synced ?? 'unsynced'}).\n * Do not edit: change the design system, mirror its tokens.json here, run design-tokens/generate.mjs.\n * Light on :root; dark on [data-theme="dark"] (Studio Web) and .dark (admin).\n */`;
  L.push(':root {');
  for (const t of tokens.color.tokens) L.push(`  --ts-${t.name}: ${resolve(t.name, 'light')};`);
  for (const t of tokens.shadow.tokens) L.push(`  --ts-${t.name}: ${typeof t.value === 'string' ? t.value : t.value.light};`);
  for (const k of ['spacing', 'radius', 'size']) for (const t of tokens[k].tokens) L.push(`  --ts-${t.name}: ${t.value};`);
  for (const [k, v] of Object.entries(tokens.type.families)) L.push(`  --ts-font-${k}: ${v};`);
  L.push('}', '[data-theme="dark"], .dark {');
  for (const t of roles) L.push(`  --ts-${t.name}: ${resolve(t.name, 'dark')};`);
  for (const t of tokens.shadow.tokens) if (typeof t.value !== 'string') L.push(`  --ts-${t.name}: ${t.value.dark};`);
  L.push('}');
  for (const g of tokens.type.groups) for (const s of g.styles) {
    const fam = s.family ?? g.family;
    L.push(`.ts-${s.name} { font-family: var(--ts-font-${fam}); font-size: ${s.fontSize}; line-height: ${s.lineHeight}; font-weight: ${s.fontWeight};${s.letterSpacing ? ` letter-spacing: ${s.letterSpacing};` : ''} }`);
  }
  return L.join('\n') + '\n';
}

// ---------------------------------------------------------------- write or check
const out = {
  'dist/ios/TSDesignTokens.swift': swift(),
  'dist/android/TSDesignTokens.kt': kotlin(),
  'dist/web/ts-tokens.css': css(),
  'dist/tokens.resolved.json': JSON.stringify(resolved, null, 1) + '\n',
};
let stale = 0;
for (const [rel, text] of Object.entries(out)) {
  const p = join(here, rel);
  if (check) {
    if (!existsSync(p) || readFileSync(p, 'utf8') !== text) { stale++; console.log(`out of date: ${rel}`); }
    continue;
  }
  mkdirSync(dirname(p), { recursive: true });
  writeFileSync(p, text);
  console.log(`wrote ${rel}`);
}
if (check) { console.log(stale ? `${stale} file(s) out of date` : 'up to date'); process.exit(stale ? 1 : 0); }
