# @capgo/capacitor-file-sharer

Share files through the native share sheet from your Capacitor app, or save them to the device on Android. On web, the same calls download the file.

<a href="https://capgo.app/?ref=plugin_file_sharer"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-file-sharer" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_file_sharer">➡️ Get started for free</a></h2>
  <p>14-day unlimited free trial. No credit card required</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_file_sharer) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-file-sharer` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-file-sharer to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_file_sharer) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_file_sharer)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-file-sharer/main/assets/github-social-preview.png" alt="@capgo/capacitor-file-sharer for Capacitor apps" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **Share**: `share()` opens the native share sheet on iOS and Android.
- **Save**: on Android, `save()` stores the file with MediaStore where supported and a legacy path on older versions. On iOS it opens the share sheet so the user picks the destination.
- **Flexible input**: pass base64 data or a local file.
- **Web fallback**: both methods download the file in the browser.
- **Platforms**: iOS, Android and Web.

## Compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.*.* | v9.*.* | Yes |
| v8.*.* | v8.*.* | On demand |
| v7.*.*         | v7.*.*                  | On demand  |
| v6.*.*         | v6.*.*                  | On demand  |

The plugin major version follows the Capacitor major version. New work targets Capacitor 9 first.

## Migrating from v8 to v9

v9 of `@capgo/capacitor-file-sharer` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-file-sharer@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

## Install

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-file-sharer` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
bun add @capgo/capacitor-file-sharer
bunx cap sync
```

## Usage

```typescript
import { FileSharer } from '@capgo/capacitor-file-sharer';

await FileSharer.share({
  filename: 'report.pdf',
  contentType: 'application/pdf',
  base64Data: reportBase64,
  title: 'Quarterly report',
  text: 'Attached report',
});
```

Share from a local file path or Capacitor file URL:

```typescript
await FileSharer.share({
  filename: 'movie.mp4',
  contentType: 'video/mp4',
  path: fileUri,
});
```

Save directly on Android or download on Web:

```typescript
const result = await FileSharer.save({
  filename: 'backup.zip',
  contentType: 'application/zip',
  base64Data: zipBase64,
  android: {
    saveDirectory: 'downloads',
    relativePath: 'Download/My App',
  },
});

console.log(result.uri);
```

## Integration Notes

### Android

- Sharing uses a `FileProvider`, `ClipData`, and URI grants so Android's chooser can read previews and thumbnails.
- `share()` resolves after the Android chooser opens. This avoids retaining large base64 payloads in activity state.
- `save()` writes to MediaStore on Android 10+ and to the matching public directory on older Android versions.
- Android 9 and below require `WRITE_EXTERNAL_STORAGE` for public saves; the plugin manifest includes it with `maxSdkVersion=28`.
- Android save directories: `downloads`, `pictures`, `movies`, `music`, and `documents`.

### iOS

- `share()` supports `base64Data` and direct local `path` sharing.
- `save()` opens the native share sheet so the user can choose Save to Files or another destination.
- Swift Package Manager and CocoaPods are both supported.

### Web

- `share()` and `save()` download the file in the browser.
- Base64 conversion is chunked to avoid large-array allocation failures in Chromium.

## Error Codes

- `ERR_PARAM_NO_FILENAME`: `filename` is missing or blank.
- `ERR_PARAM_NO_DATA`: neither `base64Data` nor `path` was provided.
- `ERR_PARAM_DATA_INVALID`: base64 input could not be decoded.
- `ERR_LOCAL_FILE_NOT_FOUND`: the provided local path or content URI could not be opened.
- `ERR_FILE_CACHING_FAILED`: the native temporary file could not be written.
- `ERR_FILE_SAVE_FAILED`: Android could not save the file to public storage.
- `ERR_ACTIVITY_NOT_FOUND`: Android could not open a share target.
- `USER_CANCELLED`: iOS share sheet was dismissed without completing.

<!-- capgo-related-plugins:start -->
## Related Capgo Plugins

### Related & complementary Capgo plugins

- [`@capgo/capacitor-file-opener`](https://github.com/Cap-go/capacitor-file-opener) ([docs](https://capgo.app/docs/plugins/file-opener/)) — Sharing and saving files via the OS share sheet on iOS, Android, and Web. Use when users need to export/send a file rather than just preview it; pair with `capacitor-share-target` to receive files shared into your app.
- [`@capgo/capacitor-share-target`](https://github.com/Cap-go/capacitor-share-target) ([docs](https://capgo.app/docs/plugins/share-target/)) — Send/export files out via OS share sheet with `capacitor-file-sharer`; receive files shared into your app with `capacitor-share-target`.

<!-- capgo-related-plugins:end -->

## API

<docgen-index>

* [`share(...)`](#share)
* [`save(...)`](#save)
* [`getPluginVersion()`](#getpluginversion)
* [Interfaces](#interfaces)
* [Type Aliases](#type-aliases)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

Capacitor File Sharer plugin.

### share(...)

```typescript
share(options: ShareFileOptions) => Promise<void>
```

Share a file using the native share sheet on Android and iOS.
On web, this downloads the file because browsers do not expose a consistent native file share target.

| Param         | Type                                                          |
| ------------- | ------------------------------------------------------------- |
| **`options`** | <code><a href="#sharefileoptions">ShareFileOptions</a></code> |

--------------------


### save(...)

```typescript
save(options: SaveFileOptions) => Promise<SaveFileResult>
```

Save a file locally.
On Android this writes to MediaStore/Downloads. On web this downloads the file.
On iOS this opens the share sheet so the user can choose Save to Files or another target.

| Param         | Type                                                          |
| ------------- | ------------------------------------------------------------- |
| **`options`** | <code><a href="#sharefileoptions">ShareFileOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#savefileresult">SaveFileResult</a>&gt;</code>

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<PluginVersionResult>
```

Returns the platform implementation version marker.

**Returns:** <code>Promise&lt;<a href="#pluginversionresult">PluginVersionResult</a>&gt;</code>

--------------------


### Interfaces


#### ShareFileOptions

Options used to share a file.

| Prop              | Type                                                                          | Description                                                                      |
| ----------------- | ----------------------------------------------------------------------------- | -------------------------------------------------------------------------------- |
| **`filename`**    | <code>string</code>                                                           | File name presented to the receiving app. Include the extension.                 |
| **`base64Data`**  | <code>string</code>                                                           | Base64 encoded file data. Data URL prefixes are accepted.                        |
| **`path`**        | <code>string</code>                                                           | Local file path, file:// URL, content:// URL, or Capacitor _capacitor_file_ URL. |
| **`contentType`** | <code>string</code>                                                           | MIME type of the file. Defaults to application/octet-stream when omitted.        |
| **`text`**        | <code>string</code>                                                           | Optional text or caption shared with the file.                                   |
| **`title`**       | <code>string</code>                                                           | Optional title for the share sheet or shared item.                               |
| **`subject`**     | <code>string</code>                                                           | Optional subject used by mail and compatible share targets.                      |
| **`android`**     | <code><a href="#androidfileshareroptions">AndroidFileSharerOptions</a></code> | Android-specific options.                                                        |


#### AndroidFileSharerOptions

Android-specific behavior for file sharing and saving.

| Prop                | Type                                                                  | Description                                                                    |
| ------------------- | --------------------------------------------------------------------- | ------------------------------------------------------------------------------ |
| **`chooserTitle`**  | <code>string</code>                                                   | Title shown at the top of the Android chooser.                                 |
| **`saveDirectory`** | <code><a href="#androidsavedirectory">AndroidSaveDirectory</a></code> | Public collection used by save(). Defaults from contentType.                   |
| **`relativePath`**  | <code>string</code>                                                   | Optional relative folder inside the selected public collection on Android 10+. |


#### SaveFileResult

Result returned by save().

| Prop      | Type                | Description                                                  |
| --------- | ------------------- | ------------------------------------------------------------ |
| **`uri`** | <code>string</code> | Native URI of the saved file when the platform provides one. |


#### PluginVersionResult

Plugin version payload.

| Prop          | Type                | Description                                                 |
| ------------- | ------------------- | ----------------------------------------------------------- |
| **`version`** | <code>string</code> | Version identifier returned by the platform implementation. |


### Type Aliases


#### AndroidSaveDirectory

Android public collection used by save().

<code>'downloads' | 'pictures' | 'movies' | 'music' | 'documents'</code>


#### SaveFileOptions

Options used to save a file locally.

<code><a href="#sharefileoptions">ShareFileOptions</a></code>

</docgen-api>

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

MPL-2.0
