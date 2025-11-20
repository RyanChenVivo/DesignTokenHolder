# Design Tokens for Xcode

This project uses Style Dictionary to transform design tokens into Xcode Assets.xcassets and SwiftUI code, supporting multiple token types.

## Project Structure

```
design-tokens/
├── tokens/
│   └── vivotek/
│       ├── colors.tokens.json          # Base color definitions
│       ├── colors-light.tokens.json    # Light mode semantic colors
│       ├── colors-dark.tokens.json     # Dark mode semantic colors
│       ├── spacing.tokens.json         # Spacing scale
│       ├── borders.tokens.json         # Border widths & radius
│       ├── typography.tokens.json      # Font families, sizes, weights
│       ├── shadows.tokens.json         # Shadow styles
│       └── ... (other token files)
├── build-formats/
│   ├── ios-color-assets.js            # Color Assets.xcassets formatter
│   ├── ios-spacing-constants.js       # Spacing & Dimensions formatter
│   ├── ios-typography.js              # Typography formatter
│   └── ios-shadows.js                 # Shadows formatter
├── build.mjs                           # Build script
├── style-dictionary.config.json        # Style Dictionary configuration
└── build/                              # Generated files
    ├── ios-assets/
    │   └── DesignTokens.xcassets/     # Generated Xcode color assets
    └── ios-swift/
        ├── DesignTokens.swift         # Base namespace
        ├── DesignTokens+Spacing.swift # Spacing, Borders, Font Sizes
        ├── DesignTokens+Typography.swift # Typography helpers
        └── DesignTokens+Shadows.swift # Shadow styles
```

## Supported Token Types

- ✅ **Colors** - HSL/Hex colors with Light/Dark mode support
- ✅ **Spacing** - 4px-based spacing scale
- ✅ **Border Width** - Border widths
- ✅ **Border Radius** - Corner radius
- ✅ **Typography** - Font families, sizes, weights, line heights
- ✅ **Shadows** - Shadow effects with Light/Dark mode support

## Features

- ✅ Automatic HSL to RGB color conversion
- ✅ DTCG (Design Token Community Group) format support
- ✅ Automatic Light/Dark mode pairing for colors and shadows
- ✅ Type-safe Swift code generation
- ✅ Standard Xcode Assets.xcassets format
- ✅ Support for color references and aliases
- ✅ Automatic rem/px to CGFloat points conversion

## Usage

### 1. Install Dependencies

```bash
cd design-tokens
npm install
```

### 2. Build Design Tokens

```bash
npm run build
```

This will:
1. Read all token files from the `tokens/` directory
2. Convert HSL colors to Hex
3. Pair Light/Dark mode colors
4. Generate Assets.xcassets to `build/ios-assets/`

### 3. Copy to Xcode Project

```bash
# Copy color assets
cp -r build/ios-assets/DesignTokens.xcassets/* ../DesignTokenHolder/Assets.xcassets/

# Copy Swift code files
cp build/ios-swift/*.swift ../DesignTokenHolder/
```

Then add these Swift files to your project in Xcode.

### 4. Usage in Swift

#### Colors
```swift
import SwiftUI

// Use colors from Asset Catalog
Text("Hello")
    .foregroundColor(Color("ColorsPrimaryBase"))
    .background(Color("ColorsSemanticBackground"))
```

Colors will automatically switch based on system Light/Dark Mode!

#### Spacing & Borders
```swift
VStack(spacing: DesignTokens.Spacing._4) {
    Text("Title")
        .padding(DesignTokens.Spacing._3)
}
.background(Color("ColorsSemanticCard"))
.cornerRadius(DesignTokens.BorderRadius.md)
.overlay(
    RoundedRectangle(cornerRadius: DesignTokens.BorderRadius.md)
        .stroke(Color("ColorsSemanticBorder"), lineWidth: DesignTokens.BorderWidth.sm)
)
```

#### Typography
```swift
// Use convenience methods
Text("Heading")
    .font(DesignTokens.Typography._3xl(weight: .bold))

Text("Body")
    .font(DesignTokens.Typography.base(weight: .medium))

// Or use font sizes directly
Text("Custom")
    .font(.system(size: DesignTokens.FontSize.lg, weight: DesignTokens.FontWeight.semibold))
```

#### Shadows
```swift
// Use shadowStyle modifier
RoundedRectangle(cornerRadius: DesignTokens.BorderRadius.lg)
    .fill(Color("ColorsSemanticCard"))
    .shadowStyle(DesignTokens.ShadowLight.md)
```

## Token Naming Convention

- **Base colors**: `ColorsBrand500`, `ColorsNeutral100`, etc.
- **Light Mode semantic colors**: `ColorsPrimaryBase`, `ColorsSuccessBase`, etc.
- **Dark Mode variants**: Automatically identified from token names containing `Dark`
  - Example: `ColorsPrimaryDarkBase` will be automatically paired as the Dark mode variant of `ColorsPrimaryBase`

## Dark Mode Pairing Logic

The formatter will automatically:
1. Identify token names containing `Dark` as Dark mode variants
2. Remove the `Dark` suffix to find the corresponding Light mode token
3. Generate a single colorset containing both appearances

Example:
- `ColorsPrimaryBase` (Light mode)
- `ColorsPrimaryDarkBase` → Paired as Dark mode of `ColorsPrimaryBase`

## Customization

### Adding New Colors

Edit or add `.tokens.json` files in the `tokens/vivotek/` directory:

```json
{
  "colors": {
    "$type": "color",
    "new-color": {
      "$value": "hsl(210, 100%, 50%)",
      "$description": "New color"
    }
  }
}
```

### Modifying HSL Conversion

Edit the `hslToHex` function in `build.mjs`.

### Modifying Output Format

Edit `build-formats/ios-color-assets.js` to customize the generated Assets.xcassets format.

## Troubleshooting

### Colors Not Generated

Ensure:
- Token files use correct DTCG format (`$value`, `$type`)
- Color values are in valid HSL format: `hsl(H, S%, L%)`
- Token `$type` is set to `"color"`

### Dark Mode Pairing Failed

Check:
- Dark mode token name contains `Dark`
- Corresponding Light mode token exists
- Warning messages in build output

## Generation Statistics

Current configuration generates:
- **Colors**: 133 color tokens → 71 colorsets (with Light/Dark mode variants)
- **Spacing**: 24 spacing tokens
- **Border Width**: 4 border width tokens
- **Border Radius**: 7 border radius tokens
- **Typography**: 9 font size tokens, 4 font weight tokens, 2 font family tokens
- **Shadows**: 10 shadow tokens (5 light + 5 dark)

## Output Files

### Assets.xcassets (Colors)
Output location: `build/ios-assets/DesignTokens.xcassets/`

Contains colorset files for all colors. Each colorset automatically includes:
- Light mode color
- Dark mode color (if corresponding *Dark variant exists)

### Swift Code Files
Output location: `build/ios-swift/`

1. **DesignTokens.swift** - Base namespace
2. **DesignTokens+Spacing.swift** - Contains:
   - `DesignTokens.Spacing` - spacing scale (_0, _1, _2, ...)
   - `DesignTokens.BorderWidth` - border width (none, sm, md, lg)
   - `DesignTokens.BorderRadius` - border radius (sm, md, lg, xl, _2xl, full)

3. **DesignTokens+Typography.swift** - Contains:
   - `DesignTokens.FontFamily` - font families (sans, mono)
   - `DesignTokens.FontWeight` - font weights (normal, medium, semibold, bold)
   - `DesignTokens.FontSize` - font sizes (xs, sm, base, lg, xl, _2xl, ...)
   - `DesignTokens.Typography` - convenience methods (xs(), sm(), base(), ...)

4. **DesignTokens+Shadows.swift** - Contains:
   - `DesignTokens.ShadowLight` - Light theme shadows (sm, md, lg, xl, _2xl)
   - `DesignTokens.ShadowDark` - Dark theme shadows (sm, md, lg, xl, _2xl)
   - `View` extension - convenient shadow application method

## Resources

- [Style Dictionary Documentation](https://styledictionary.com)
- [DTCG Specification](https://tr.designtokens.org/format/)
- [Xcode Assets Catalog Format](https://developer.apple.com/library/archive/documentation/Xcode/Reference/xcode_ref-Asset_Catalog_Format/)
