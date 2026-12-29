# ViewerBy2nd

2 台目のモニターやプロジェクターに、画像・PDF・動画だけを映す Windows 用のビューアーです。手元の「操作画面」で次の資料を確かめてから、「スクリーン」に出せます。

- 画像（jpg / png / bmp / webp / svg）、PDF、動画（mp4 / avi / mov / wmv）
- ページ送り、拡大・縮小、回転、半ページずつ表示
- 一覧の並びとページ・拡大率を「発表セット」（`.vb2set`）に保存

使い方とキーは [src/store/README.txt](src/store/README.txt)、変更点は [CHANGELOG.md](CHANGELOG.md) にあります。

## ビルド

Windows 10 / 11（64 ビット）と、[ActBa64](https://github.com/bellyoshi/ActBa64) が要ります。`.rc` の `VERSIONINFO` に対応した版（v0.3.9 より後）を使ってください。

```powershell
powershell -ExecutionPolicy Bypass -File src\get_pdfium.ps1
powershell -ExecutionPolicy Bypass -File src\store\make_dist.ps1 -Compiler <actba64.exe のパス>
```

`build\viewerby2nd` に、配る一式ができます。環境変数 `ACTBA64` に `actba64.exe` のパスを入れておくと、`-Compiler` を省けます。MSIX は `src\store\make_msix.ps1` で作ります。

## Lazarus 版

v1.x のソースは [lazarus ブランチ](https://github.com/bellyoshi/ViewerBy2nd/tree/lazarus)にあります。

## ライセンス

[MIT License](LICENSE)。PDF の表示に [PDFium](https://pdfium.googlesource.com/pdfium/) を使います（`get_pdfium.ps1` がダウンロードします。リポジトリーには入れていません）。
