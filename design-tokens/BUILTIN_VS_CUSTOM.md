# Style Dictionary 內建格式 vs 自定義格式對比

## 測試結果總結

### ❌ 內建格式的問題

#### 1. **數值錯誤（最嚴重）**
```swift
// 內建格式 (ios-swift transformGroup)
bordersWidthSm = CGFloat(16.00)    // ❌ 應該是 1，卻是 16
bordersWidthMd = CGFloat(32.00)    // ❌ 應該是 2，卻是 32
bordersWidthLg = CGFloat(64.00)    // ❌ 應該是 4，卻是 64
bordersRadiusFull = CGFloat(159984.00)  // ❌ 應該是 9999，卻是 159984！

// 我們的自定義格式
static let sm: CGFloat = 1         // ✅ 正確
static let md: CGFloat = 2         // ✅ 正確
static let lg: CGFloat = 4         // ✅ 正確
static let full: CGFloat = 9999    // ✅ 正確
```

**原因**: `ios-swift` transformGroup 包含 `size/swift/remToCGFloat` transform，
它假設所有數值都是 `rem` 單位（Web 標準），所以 px 值都被乘以了 16。

#### 2. **扁平化命名**
```swift
// 內建格式
public static let bordersWidthSm = CGFloat(16.00)
public static let bordersRadiusSm = CGFloat(2.00)
public static let spacing1 = CGFloat(4.00)
public static let typographyFontSizeBase = CGFloat(16.00)

// 使用方式
padding(.all, DesignTokens.bordersWidthSm)  // ❌ 不夠語義化
```

```swift
// 我們的自定義格式
enum BorderWidth {
    static let sm: CGFloat = 1
}
enum BorderRadius {
    static let sm: CGFloat = 2
}
enum Spacing {
    static let _1: CGFloat = 4
}

// 使用方式
padding(.all, DesignTokens.BorderWidth.sm)  // ✅ 清晰的命名空間
```

#### 3. **沒有 allCases**
```swift
// 內建格式 - 不支援
// ❌ 無法動態遍歷所有 tokens

// 我們的自定義格式
static let allCases: [(name: String, value: CGFloat, description: String)] = [...]

// ✅ 可以動態遍歷
ForEach(DesignTokens.Spacing.allCases, id: \.name) { spacing in
    // ...
}
```

#### 4. **使用 UIKit 而非 SwiftUI**
```swift
// 內建格式
import UIKit  // ❌ 舊的 UIKit

// 我們的自定義格式
import SwiftUI  // ✅ 現代的 SwiftUI
```

#### 5. **Description 格式**
```swift
// 內建格式
public static let spacing1 = CGFloat(4.00) /** 4px - Base unit */
// ❌ inline 註釋，不會出現在 Xcode 自動補全中

// 我們的自定義格式
/// 4px - Base unit
static let _1: CGFloat = 4
// ✅ doc comments，會出現在 Xcode 自動補全中
```

## 對比表

| 特性 | Style Dictionary 內建 | 我們的自定義 Formatters |
|------|----------------------|----------------------|
| **數值正確性** | ❌ rem 轉換錯誤 (×16) | ✅ 正確的 px 轉換 |
| **命名結構** | ❌ 扁平化 `spacingSm` | ✅ 分層 `Spacing.sm` |
| **類型** | ⚠️ `CGFloat` | ✅ `CGFloat` |
| **allCases** | ❌ 不支援 | ✅ 支援動態遍歷 |
| **Description** | ⚠️ inline 註釋 `/** */` | ✅ doc comments `///` |
| **Framework** | ❌ UIKit | ✅ SwiftUI |
| **代碼可維護性** | ⚠️ 一般 | ✅ 優化過 |

## 測試檔案位置

- 內建格式測試輸出：`build/ios-swift-builtin/`
  - `DesignTokens-Builtin-Enum.swift`
  - `DesignTokens-Builtin-Class.swift`

- 我們的自定義格式：`build/ios-swift/`
  - `DesignTokens+Spacing.swift`
  - `DesignTokens+Typography.swift`
  - `DesignTokens+Shadows.swift`

## 結論

**內建格式不適合我們的使用場景**，原因：

1. ❌ **數值計算錯誤** - 最嚴重的問題，會導致 UI 完全錯誤
2. ❌ **命名結構不符合 Swift 最佳實踐** - 扁平化不利於大型項目
3. ❌ **缺少動態遍歷功能** - 無法實現 showcase 頁面
4. ❌ **使用舊的 UIKit** - 不符合現代 SwiftUI 開發
5. ❌ **Documentation 格式** - 不利於開發體驗

**我們必須繼續使用自定義 formatters 來滿足專案需求。**

## Style Dictionary 對我們的真正價值

雖然內建格式不適用，但 Style Dictionary 仍然提供價值：

1. ✅ **Token 管理和解析** - DTCG 標準支援
2. ✅ **Build system** - 執行自定義 formatters 的框架
3. ✅ **Colors 的 Assets.xcassets 生成** - 唯一真正省下工作的部分
4. ✅ **跨平台潛力** - 未來支援 Android/Web 的基礎
5. ✅ **內建顏色轉換** - `color/hex` transform 原生支援 HSL

**結論：Style Dictionary 作為基礎框架有價值，但需要大量自定義才能滿足 iOS/SwiftUI 專案需求。**
