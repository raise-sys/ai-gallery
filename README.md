# AI Gallery

AIで作った音楽・画像・動画と、そのプロンプトを記録するギャラリー。

公開URL: https://raise-sys.github.io/ai-gallery/

## 作品を追加する

1. ファイルを `media/` に置く（例: `media/002-gemini-music.mp3`）。ファイル名は英数字にしておくと安全。
2. `data.json` に1件追加する。

```json
{
  "id": "002",
  "date": "2026-12-13",
  "type": "music",
  "service": "Gemini",
  "title": "タイトル",
  "file": "media/002-gemini-music.mp3",
  "prompt": "使ったプロンプト",
  "notes": "",
  "rating": null,
  "tags": []
}
```

- `type` は `music` / `image` / `video` のどれか。
- `rating` は 1〜5、未評価なら `null`。

3. PowerShell で `./deploy.ps1` を実行（または `git add -A && git commit -m "..." && git push`）。
