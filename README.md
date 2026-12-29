# ViewerBy2nd

A Windows viewer that shows only your images, PDFs and videos on a second monitor or projector. Check the next item in the control window on the first monitor, then send it to the screen. The user interface is in Japanese.

[日本語](README-ja.md)

- Images (jpg / png / bmp / webp / svg), PDF, videos (mp4 / avi / mov / wmv)
- Paging, zoom, rotation, half-page view
- Save the list order, pages and zoom as a presentation set (`.vb2set`)

## Build

You need 64-bit Windows 10 / 11 and [ActBa64](https://github.com/bellyoshi/ActBa64) with `VERSIONINFO` support (newer than v0.3.9).

```powershell
powershell -ExecutionPolicy Bypass -File src\get_pdfium.ps1
powershell -ExecutionPolicy Bypass -File src\store\make_dist.ps1 -Compiler <path to actba64.exe>
```

The files to distribute are written to `build\viewerby2nd`.

The Lazarus version (v1.x) is on the [lazarus branch](https://github.com/bellyoshi/ViewerBy2nd/tree/lazarus).

## License

[MIT License](LICENSE). PDFs are rendered with [PDFium](https://pdfium.googlesource.com/pdfium/), which `get_pdfium.ps1` downloads; it is not in this repository.
