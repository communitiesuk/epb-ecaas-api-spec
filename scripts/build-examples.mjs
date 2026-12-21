import fs from "node:fs";

const INPUT_FILE = "./example_request.json";
const OUTPUT_FILE = "./generated-example-request.tsp";

/**
 * Formats an object key for TypeSpec.
 * Uses a plain identifier if valid; otherwise wraps it in backticks.
 */
function formatKey(key) {
  if (/^[a-zA-Z_$][a-zA-Z0-9_$]*$/.test(key)) {
    return key;
  }
  const escaped = key.replace(/`/g, "\\`");
  return `\`${escaped}\``;
}

/**
 * Formats a JavaScript array into a TypeSpec array literal (#[ ... ]).
 */
function formatArray(items, indentLevel) {
  if (items.length === 0) {
    return "#[]";
  }

  const closingIndent = "  ".repeat(indentLevel);
  const itemIndent = "  ".repeat(indentLevel + 1);

  const formattedItems = items
    .map((item) => `${itemIndent}${toTypeSpecLiteral(item, indentLevel + 1)}`)
    .join(",\n");

  return `#[\n${formattedItems}\n${closingIndent}]`;
}

/**
 * Formats a plain JavaScript object into a TypeSpec object literal (#{ ... }).
 */
function formatObject(obj, indentLevel) {
  const entries = Object.entries(obj);
  if (entries.length === 0) {
    return "#{}";
  }

  const closingIndent = "  ".repeat(indentLevel);
  const propIndent = "  ".repeat(indentLevel + 1);

  const formattedProps = entries
    .map(([key, value]) => {
      const formattedKey = formatKey(key);
      const formattedValue = toTypeSpecLiteral(value, indentLevel + 1);
      return `${propIndent}${formattedKey}: ${formattedValue}`;
    })
    .join(",\n");

  return `#{\n${formattedProps}\n${closingIndent}}`;
}

/**
 * Recursively converts any JSON-compatible value into TypeSpec literal syntax.
 */
function toTypeSpecLiteral(value, indentLevel = 0) {
  if (value === null) {
    return "null";
  }

  if (typeof value !== "object") {
    return JSON.stringify(value);
  }

  if (Array.isArray(value)) {
    return formatArray(value, indentLevel);
  }

  return formatObject(value, indentLevel);
}

// Read JSON and write the generated TypeSpec file
const parsedData = JSON.parse(fs.readFileSync(INPUT_FILE, "utf-8"));

const tspContent = 
  `// AUTO-GENERATED FROM example_request.json - DO NOT EDIT
  namespace EnergyCalculationAsAService.Examples;
  
  const exampleRequest = ${toTypeSpecLiteral(parsedData)};
  `;

fs.writeFileSync(OUTPUT_FILE, tspContent);
