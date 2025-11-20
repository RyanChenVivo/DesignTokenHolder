// build.js
import StyleDictionary from "style-dictionary";
import { readFileSync } from "fs";
import iosColorAssets from "./build-formats/ios-color-assets.js";
import iosSpacingConstants from "./build-formats/ios-spacing-constants.js";
import iosTypography from "./build-formats/ios-typography.js";
import iosShadows from "./build-formats/ios-shadows.js";

// Helper function to convert HSL to Hex
function hslToHex(hslString) {
  const hslMatch = hslString.match(/hsl\((\d+),\s*(\d+)%,\s*(\d+)%\)/);
  if (!hslMatch) return hslString;

  const h = parseInt(hslMatch[1]);
  const s = parseInt(hslMatch[2]) / 100;
  const l = parseInt(hslMatch[3]) / 100;

  const c = (1 - Math.abs(2 * l - 1)) * s;
  const x = c * (1 - Math.abs(((h / 60) % 2) - 1));
  const m = l - c / 2;

  let r = 0, g = 0, b = 0;
  if (h >= 0 && h < 60) { r = c; g = x; b = 0; }
  else if (h >= 60 && h < 120) { r = x; g = c; b = 0; }
  else if (h >= 120 && h < 180) { r = 0; g = c; b = x; }
  else if (h >= 180 && h < 240) { r = 0; g = x; b = c; }
  else if (h >= 240 && h < 300) { r = x; g = 0; b = c; }
  else if (h >= 300 && h < 360) { r = c; g = 0; b = x; }

  const toHex = (val) => {
    const hex = Math.round((val + m) * 255).toString(16);
    return hex.length === 1 ? '0' + hex : hex;
  };

  return `#${toHex(r)}${toHex(g)}${toHex(b)}`;
}

// Register custom transform for HSL to Hex
StyleDictionary.registerTransform({
  name: 'color/hsl-to-hex',
  type: 'value',
  transitive: true,
  filter: (token) => token.$type === 'color' || token.type === 'color',
  transform: (token) => {
    const value = token.$value || token.value;
    if (typeof value === 'string' && value.startsWith('hsl(')) {
      return hslToHex(value);
    }
    return value;
  },
});

// Register custom formats
StyleDictionary.registerFormat(iosColorAssets);
StyleDictionary.registerFormat(iosSpacingConstants);
StyleDictionary.registerFormat(iosTypography);
StyleDictionary.registerFormat(iosShadows);

// Read the config file
const config = JSON.parse(readFileSync("./style-dictionary.config.json", "utf8"));

// Build with the config
const sd = new StyleDictionary(config);
await sd.buildAllPlatforms();
