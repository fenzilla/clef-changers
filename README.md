# Clef Changers

Upload sheet music as a PDF or a photo, and get it back rewritten in another clef, or transposed for another instrument.

- Pages are read one at a time, in order. The key and time signature carry over from page to page.
- Choose the instrument the music is written for, and the instrument or clef you want. Transposing instruments (B♭ trumpet and clarinet, E♭ alto sax, F horn and others) get the right key automatically.
- **Octave: Fit the staff** moves the music by whole octaves so most notes sit on the staff instead of on ledger lines.
- **Staves: Top staff only** pulls the melody out of a piano or choir score.
- Check each converted page against the original scan, and correct any note under **Fix the notation**.
- Download the result as a PDF, or as ABC notation, a plain-text music format that MuseScore and other programs can import.

## Where it runs

Clef Changers is built as a [Claude](https://claude.ai) artifact. Claude reads the notes from each page image using the viewer's own Claude account.

Opened as a plain web page (for example `index.html`, or GitHub Pages), the app still shows the example and converts notation you type or paste in. Reading uploaded pages, and the download buttons, only work inside Claude. Running it standalone would mean calling the Anthropic API with your own API key, which this version doesn't do.

## Files

| File | What it is |
| --- | --- |
| `clef-changers.html` | The app. This is the file published as the Claude artifact. |
| `index.html` | The same app wrapped as a standalone web page. Generated: don't edit it by hand. |
| `build.ps1` | Regenerates `index.html` from `clef-changers.html`. |

After editing `clef-changers.html`, run:

```powershell
./build.ps1
```

## Built with

- [abcjs](https://www.abcjs.net/) draws and transposes the music.
- [PDF.js](https://mozilla.github.io/pdf.js/) turns PDF pages into images.
- [jsPDF](https://github.com/parallax/jsPDF) builds the downloaded PDF.

The example melody is Beethoven's *Ode to Joy* theme, which is in the public domain.
