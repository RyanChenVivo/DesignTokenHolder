//
// TokensShowcaseView.swift
// DesignTokenHolder
//
// Showcase all design tokens
//

import SwiftUI

struct TokensShowcaseView: View {
    @AppStorage("userTheme") private var userTheme: String = "system"

    var body: some View {
        NavigationView {
            List {
                Section {
                    NavigationLink("Colors", destination: ColorsShowcase())
                    NavigationLink("Typography", destination: TypographyShowcase())
                    NavigationLink("Spacing", destination: SpacingShowcase())
                    NavigationLink("Shadows", destination: ShadowsShowcase())
                    NavigationLink("Borders", destination: BordersShowcase())
                } header: {
                    Text("Design Token Categories")
                }
            }
            .navigationTitle("Design Tokens")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    ThemeToggleButton(userTheme: $userTheme)
                }
            }
        }
        .preferredColorScheme(getColorScheme(from: userTheme))
    }

    private func getColorScheme(from theme: String) -> ColorScheme? {
        switch theme {
        case "light": return .light
        case "dark": return .dark
        default: return nil
        }
    }
}

// MARK: - Theme Toggle Button
struct ThemeToggleButton: View {
    @Binding var userTheme: String

    var body: some View {
        Menu {
            Button {
                userTheme = "light"
            } label: {
                HStack {
                    Text("Light")
                    if userTheme == "light" {
                        Image(systemName: "checkmark")
                    }
                }
            }

            Button {
                userTheme = "dark"
            } label: {
                HStack {
                    Text("Dark")
                    if userTheme == "dark" {
                        Image(systemName: "checkmark")
                    }
                }
            }

            Button {
                userTheme = "system"
            } label: {
                HStack {
                    Text("System")
                    if userTheme == "system" {
                        Image(systemName: "checkmark")
                    }
                }
            }
        } label: {
            Image(systemName: themeIcon)
                .imageScale(.large)
        }
    }

    private var themeIcon: String {
        switch userTheme {
        case "light": return "sun.max.fill"
        case "dark": return "moon.fill"
        default: return "circle.lefthalf.filled"
        }
    }
}

// MARK: - Typography Showcase
struct TypographyShowcase: View {
    @AppStorage("userTheme") private var userTheme: String = "system"

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: DesignTokens.Spacing._4) {
                Group {
                    Text("Font Sizes")
                        .font(DesignTokens.Typography.xl(weight: .bold))
                        .padding(.bottom, DesignTokens.Spacing._2)

                    Text("Extra Small (xs) - 12pt")
                        .font(DesignTokens.Typography.xs())

                    Text("Small (sm) - 14pt")
                        .font(DesignTokens.Typography.sm())

                    Text("Base - 16pt")
                        .font(DesignTokens.Typography.base())

                    Text("Large (lg) - 18pt")
                        .font(DesignTokens.Typography.lg())

                    Text("Extra Large (xl) - 20pt")
                        .font(DesignTokens.Typography.xl())

                    Text("2XL - 24pt")
                        .font(DesignTokens.Typography._2xl())

                    Text("3XL - 30pt")
                        .font(DesignTokens.Typography._3xl())

                    Text("4XL - 36pt")
                        .font(DesignTokens.Typography._4xl())

                    Text("5XL - 48pt")
                        .font(DesignTokens.Typography._5xl())
                }

                Divider()
                    .padding(.vertical, DesignTokens.Spacing._4)

                Group {
                    Text("Font Weights")
                        .font(DesignTokens.Typography.xl(weight: .bold))
                        .padding(.bottom, DesignTokens.Spacing._2)

                    Text("Regular Weight")
                        .font(DesignTokens.Typography.base(weight: DesignTokens.FontWeight.normal))

                    Text("Medium Weight")
                        .font(DesignTokens.Typography.base(weight: DesignTokens.FontWeight.medium))

                    Text("Semibold Weight")
                        .font(DesignTokens.Typography.base(weight: DesignTokens.FontWeight.semibold))

                    Text("Bold Weight")
                        .font(DesignTokens.Typography.base(weight: DesignTokens.FontWeight.bold))
                }
            }
            .padding(DesignTokens.Spacing._4)
        }
        .navigationTitle("Typography")
        .background(Color("ColorsSemanticBackground"))
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                ThemeToggleButton(userTheme: $userTheme)
            }
        }
    }
}

// MARK: - Spacing Showcase
struct SpacingShowcase: View {
    @AppStorage("userTheme") private var userTheme: String = "system"

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: DesignTokens.Spacing._4) {
                Text("Spacing Scale")
                    .font(DesignTokens.Typography.xl(weight: .bold))
                    .padding(.bottom, DesignTokens.Spacing._2)

                ForEach([
                    ("0", DesignTokens.Spacing._0, "0px"),
                    ("1", DesignTokens.Spacing._1, "4px"),
                    ("2", DesignTokens.Spacing._2, "8px"),
                    ("3", DesignTokens.Spacing._3, "12px"),
                    ("4", DesignTokens.Spacing._4, "16px"),
                    ("5", DesignTokens.Spacing._5, "20px"),
                    ("6", DesignTokens.Spacing._6, "24px"),
                    ("8", DesignTokens.Spacing._8, "32px"),
                    ("10", DesignTokens.Spacing._10, "40px"),
                    ("12", DesignTokens.Spacing._12, "48px"),
                ], id: \.0) { name, value, description in
                    HStack {
                        Text("Spacing.\(name)")
                            .font(DesignTokens.Typography.sm(weight: .medium))
                            .frame(width: 100, alignment: .leading)

                        Rectangle()
                            .fill(Color("ColorsPrimaryBase"))
                            .frame(width: value, height: 20)

                        Text(description)
                            .font(DesignTokens.Typography.xs())
                            .foregroundColor(Color("ColorsMutedForeground"))
                    }
                    .padding(.vertical, 4)
                }
            }
            .padding(DesignTokens.Spacing._4)
        }
        .navigationTitle("Spacing")
        .background(Color("ColorsSemanticBackground"))
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                ThemeToggleButton(userTheme: $userTheme)
            }
        }
    }
}

// MARK: - Shadows Showcase
struct ShadowsShowcase: View {
    @AppStorage("userTheme") private var userTheme: String = "system"

    var body: some View {
        ScrollView {
            VStack(spacing: DesignTokens.Spacing._6) {
                // Light Theme Shadows Section
                VStack(alignment: .leading, spacing: DesignTokens.Spacing._4) {
                    Text("Light Theme Shadows")
                        .font(DesignTokens.Typography.xl(weight: .bold))
                        .foregroundColor(Color("ColorsSemanticForeground"))
                        .padding(.horizontal, DesignTokens.Spacing._4)
                        .padding(.top, DesignTokens.Spacing._4)

                    VStack(spacing: DesignTokens.Spacing._4) {
                        ShadowCard(title: "Small (sm)", shadow: DesignTokens.ShadowLight.sm)
                        ShadowCard(title: "Medium (md)", shadow: DesignTokens.ShadowLight.md)
                        ShadowCard(title: "Large (lg)", shadow: DesignTokens.ShadowLight.lg)
                        ShadowCard(title: "Extra Large (xl)", shadow: DesignTokens.ShadowLight.xl)
                        ShadowCard(title: "2XL", shadow: DesignTokens.ShadowLight._2xl)
                    }
                    .padding(DesignTokens.Spacing._4)
                    .background(Color.white)
                    .cornerRadius(DesignTokens.BorderRadius.lg)
                }

                // Dark Theme Shadows Section
                VStack(alignment: .leading, spacing: DesignTokens.Spacing._4) {
                    Text("Dark Theme Shadows")
                        .font(DesignTokens.Typography.xl(weight: .bold))
                        .foregroundColor(Color("ColorsSemanticForeground"))
                        .padding(.horizontal, DesignTokens.Spacing._4)
                        .padding(.top, DesignTokens.Spacing._4)

                    VStack(spacing: DesignTokens.Spacing._4) {
                        ShadowCard(title: "Small (sm)", shadow: DesignTokens.ShadowDark.sm)
                        ShadowCard(title: "Medium (md)", shadow: DesignTokens.ShadowDark.md)
                        ShadowCard(title: "Large (lg)", shadow: DesignTokens.ShadowDark.lg)
                        ShadowCard(title: "Extra Large (xl)", shadow: DesignTokens.ShadowDark.xl)
                        ShadowCard(title: "2XL", shadow: DesignTokens.ShadowDark._2xl)
                    }
                    .padding(DesignTokens.Spacing._4)
                    .background(Color.white)
                    .cornerRadius(DesignTokens.BorderRadius.lg)
                }
            }
            .padding(DesignTokens.Spacing._4)
        }
        .navigationTitle("Shadows")
        .background(Color("ColorsSemanticBackground"))
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                ThemeToggleButton(userTheme: $userTheme)
            }
        }
    }
}

struct ShadowCard: View {
    let title: String
    let shadow: DesignTokens.ShadowStyle

    var body: some View {
        VStack {
            Text(title)
                .font(DesignTokens.Typography.base(weight: .medium))
                .foregroundColor(Color("ColorsSemanticForeground"))
            Text("Radius: \(Int(shadow.radius))pt, x: \(Int(shadow.x))pt, y: \(Int(shadow.y))pt")
                .font(DesignTokens.Typography.xs())
                .foregroundColor(Color("ColorsMutedForeground"))
        }
        .frame(maxWidth: .infinity)
        .padding(DesignTokens.Spacing._4)
        .background(Color("ColorsSemanticCard"))
        .cornerRadius(DesignTokens.BorderRadius.md)
        .shadowStyle(shadow)
    }
}

// MARK: - Borders Showcase
struct BordersShowcase: View {
    @AppStorage("userTheme") private var userTheme: String = "system"

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: DesignTokens.Spacing._6) {
                // Border Radius
                Text("Border Radius")
                    .font(DesignTokens.Typography.xl(weight: .bold))

                VStack(spacing: DesignTokens.Spacing._4) {
                    ForEach([
                        ("none", DesignTokens.BorderRadius.none, "No rounding - sharp corners"),
                        ("sm", DesignTokens.BorderRadius.sm, "2px - Subtle rounding"),
                        ("md", DesignTokens.BorderRadius.md, "4px - Standard rounding"),
                        ("lg", DesignTokens.BorderRadius.lg, "8px - Noticeable rounding"),
                        ("xl", DesignTokens.BorderRadius.xl, "12px - Large rounding"),
                        ("2xl", DesignTokens.BorderRadius._2xl, "16px - Extra large rounding"),
                        ("full", DesignTokens.BorderRadius.full, "Full rounding - circular/pill shapes"),
                    ], id: \.0) { name, radius, description in
                        BorderRadiusExample(name: name, radius: radius, description: description)
                    }
                }

                Divider()
                    .padding(.vertical, DesignTokens.Spacing._4)

                // Border Width
                Text("Border Width")
                    .font(DesignTokens.Typography.xl(weight: .bold))

                VStack(spacing: DesignTokens.Spacing._4) {
                    ForEach([
                        ("none", DesignTokens.BorderWidth.none, "No border"),
                        ("sm", DesignTokens.BorderWidth.sm, "Thin border"),
                        ("md", DesignTokens.BorderWidth.md, "Medium border"),
                        ("lg", DesignTokens.BorderWidth.lg, "Thick border"),
                    ], id: \.0) { name, width, description in
                        BorderWidthExample(name: name, width: width, description: description)
                    }
                }
            }
            .padding(DesignTokens.Spacing._4)
        }
        .navigationTitle("Borders")
        .background(Color("ColorsSemanticBackground"))
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                ThemeToggleButton(userTheme: $userTheme)
            }
        }
    }
}

struct BorderRadiusExample: View {
    let name: String
    let radius: CGFloat
    let description: String

    var body: some View {
        HStack {
            Text("radius.\(name)")
                .font(DesignTokens.Typography.sm(weight: .medium))
                .frame(width: 100, alignment: .leading)

            RoundedRectangle(cornerRadius: radius)
                .fill(Color("ColorsPrimaryBase"))
                .frame(width: 80, height: 80)

            Text(description)
                .font(DesignTokens.Typography.xs())
                .foregroundColor(Color("ColorsMutedForeground"))

            Spacer()
        }
    }
}

struct BorderWidthExample: View {
    let name: String
    let width: CGFloat
    let description: String

    var body: some View {
        HStack {
            Text("width.\(name)")
                .font(DesignTokens.Typography.sm(weight: .medium))
                .frame(width: 100, alignment: .leading)

            RoundedRectangle(cornerRadius: DesignTokens.BorderRadius.md)
                .stroke(Color("ColorsPrimaryBase"), lineWidth: width)
                .frame(width: 80, height: 80)

            Text(description)
                .font(DesignTokens.Typography.xs())
                .foregroundColor(Color("ColorsMutedForeground"))

            Spacer()
        }
    }
}

// MARK: - Colors Showcase
struct ColorsShowcase: View {
    @AppStorage("userTheme") private var userTheme: String = "system"

    var body: some View {
        ScrollView {
            VStack(spacing: DesignTokens.Spacing._5) {
                // Primary Colors
                ColorSection(title: "Primary Colors", colors: [
                    ("Primary", "ColorsPrimaryBase"),
                    ("Primary Foreground", "ColorsPrimaryForeground"),
                    ("Primary Background", "ColorsPrimaryBackground")
                ])

                // Brand Colors
                ColorSection(title: "Brand Colors", colors: [
                    ("Brand 500", "ColorsBrand500"),
                    ("Brand 300", "ColorsBrand300"),
                    ("Brand 700", "ColorsBrand700")
                ])

                // Semantic Colors
                ColorSection(title: "Semantic Colors", colors: [
                    ("Success", "ColorsSuccessBase"),
                    ("Warning", "ColorsWarningBase"),
                    ("Error", "ColorsErrorBase"),
                    ("Info", "ColorsInfoBase")
                ])

                // Neutral Colors
                ColorSection(title: "Neutral Colors", colors: [
                    ("Neutral 100", "ColorsNeutral100"),
                    ("Neutral 300", "ColorsNeutral300"),
                    ("Neutral 500", "ColorsNeutral500"),
                    ("Neutral 700", "ColorsNeutral700"),
                    ("Neutral 900", "ColorsNeutral900")
                ])
            }
            .padding(DesignTokens.Spacing._4)
        }
        .navigationTitle("Colors")
        .background(Color("ColorsSemanticBackground"))
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                ThemeToggleButton(userTheme: $userTheme)
            }
        }
    }
}

struct ColorSection: View {
    let title: String
    let colors: [(String, String)]

    var body: some View {
        VStack(alignment: .leading, spacing: DesignTokens.Spacing._3) {
            Text(title)
                .font(DesignTokens.Typography.lg(weight: .semibold))
                .foregroundColor(Color("ColorsSemanticForeground"))

            ForEach(colors, id: \.1) { name, colorName in
                HStack {
                    RoundedRectangle(cornerRadius: DesignTokens.BorderRadius.md)
                        .fill(Color(colorName))
                        .frame(width: 60, height: 60)
                        .overlay(
                            RoundedRectangle(cornerRadius: DesignTokens.BorderRadius.md)
                                .stroke(Color("ColorsSemanticBorder"), lineWidth: DesignTokens.BorderWidth.sm)
                        )

                    VStack(alignment: .leading) {
                        Text(name)
                            .font(DesignTokens.Typography.sm(weight: .medium))
                            .foregroundColor(Color("ColorsSemanticForeground"))
                        Text(colorName)
                            .font(DesignTokens.Typography.xs())
                            .foregroundColor(Color("ColorsMutedForeground"))
                    }

                    Spacer()
                }
                .padding(DesignTokens.Spacing._3)
                .background(Color("ColorsSemanticCard"))
                .cornerRadius(DesignTokens.BorderRadius.lg)
            }
        }
    }
}

#Preview {
    TokensShowcaseView()
}
