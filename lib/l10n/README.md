# Localization (l10n)

## Architecture

- **ARB files** in this directory are the single source of truth for all UI strings.
- **Template:** `app_en.arb` — defines all keys and holds English text; use `@key` for descriptions and placeholders.
- **Other locales:** `app_ar.arb`, `app_de.arb`, `app_es.arb`, `app_fr.arb`, `app_it.arb`, `app_ja.arb`, `app_ko.arb`, `app_pt.arb`.

## Rules

1. **Identical keys** — Every ARB file must contain exactly the same set of keys (only values differ). Add new keys to all files when introducing a new string.
2. **UI only** — Translate only user-visible text. Do not translate variables, class names, file names, functions, or identifiers.
3. **Placeholders** — Use `{placeholderName}` in values and define them in the template with `@key` and `"placeholders": { "placeholderName": { "type": "String" } }` (or `"type": "int"`).

## Usage in code

- Use `context.l10n.keyName` (see `app_localizations_extension.dart`).
- For parameterized messages: `context.l10n.pageNotFound(uri)`, `context.l10n.fieldIsRequired(fieldName)`.

## Regenerating

After editing ARB files, run:

```bash
flutter gen-l10n
```

Generated code is in `generated/` and should not be edited by hand.
