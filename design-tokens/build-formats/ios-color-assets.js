// build-formats/ios-color-assets.js
import fs from "fs";
import path from "path";

const CONTENTS = {
  info: { author: "xcode", version: 1 },
};

const createDir = (dir) => {
  try { fs.mkdirSync(dir, { recursive: true }); }
  catch (err) { if (err.code !== "EEXIST") throw err; }
};

// Convert hex color to RGB components (0-1)
const hexToRgb = (hex) => {
  const result = /^#?([a-f\d]{2})([a-f\d]{2})([a-f\d]{2})$/i.exec(hex);
  return result ? {
    r: (parseInt(result[1], 16) / 255).toFixed(3),
    g: (parseInt(result[2], 16) / 255).toFixed(3),
    b: (parseInt(result[3], 16) / 255).toFixed(3),
    a: "1.000"
  } : null;
};

// Create a color component object for the colorset
const createColorComponent = (hex) => {
  const rgb = hexToRgb(hex);
  if (!rgb) return null;

  return {
    "color-space": "srgb",
    components: {
      red: rgb.r,
      green: rgb.g,
      blue: rgb.b,
      alpha: rgb.a,
    },
  };
};

export default {
  name: "ios-color-assets",
  format: ({ dictionary, platform, file }) => {
    const buildPath = platform.buildPath || "build/";
    const assetPath = path.join(buildPath, "DesignTokens.xcassets");
    createDir(assetPath);
    fs.writeFileSync(`${assetPath}/Contents.json`, JSON.stringify(CONTENTS, null, 2));

    // Filter color tokens
    const colorTokens = dictionary.allTokens.filter((token) =>
      token.$type === "color" || token.type === "color"
    );

    console.log(`Found ${colorTokens.length} color tokens`);

    // Group tokens by base name (without -dark suffix)
    const tokenGroups = new Map();

    colorTokens.forEach((token) => {
      const name = token.name;

      // Check if this is a dark variant
      const isDark = name.includes('Dark');
      const baseName = isDark ? name.replace(/Dark/g, '') : name;

      if (!tokenGroups.has(baseName)) {
        tokenGroups.set(baseName, { light: null, dark: null });
      }

      const group = tokenGroups.get(baseName);
      if (isDark) {
        group.dark = token;
      } else {
        group.light = token;
      }
    });

    // Generate colorsets
    tokenGroups.forEach((group, baseName) => {
      const lightToken = group.light;
      const darkToken = group.dark;

      // Skip if no light variant
      if (!lightToken) {
        console.warn(`Skipping ${baseName}: no light variant found`);
        return;
      }

      const colorsetPath = `${assetPath}/${baseName}.colorset`;
      createDir(colorsetPath);

      const lightColor = createColorComponent(lightToken.$value);
      if (!lightColor) {
        console.warn(`Skipping ${baseName}: invalid light color value`);
        return;
      }

      // Build colors array
      const colors = [
        {
          idiom: "universal",
          color: lightColor,
        },
      ];

      // Add dark variant if available
      if (darkToken) {
        const darkColor = createColorComponent(darkToken.$value);
        if (darkColor) {
          colors.push({
            idiom: "universal",
            appearances: [
              {
                appearance: "luminosity",
                value: "dark",
              },
            ],
            color: darkColor,
          });
        }
      }

      fs.writeFileSync(
        `${colorsetPath}/Contents.json`,
        JSON.stringify({
          colors,
          ...CONTENTS,
        }, null, 2)
      );
    });

    console.log(`Generated ${tokenGroups.size} colorsets`);
    return ""; // formatter must return a string
  },
};
