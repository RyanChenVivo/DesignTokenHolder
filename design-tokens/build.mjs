// build.js
import StyleDictionary from "style-dictionary";
import { readFileSync } from "fs";
import iosColorAssets from "./build-formats/ios-color-assets.js";
import iosSpacingConstants from "./build-formats/ios-spacing-constants.js";
import iosTypography from "./build-formats/ios-typography.js";
import iosShadows from "./build-formats/ios-shadows.js";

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
