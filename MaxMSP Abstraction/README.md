# Max/MSP Abstractions:
## br.noise.1.0



By Brian Riordan  
guaguanco127 [at] gmail [dot] com  
brianriordanmusic [at] gmail [dot] com  
[https://www.brianriordanmusic.com/](https://www.brianriordanmusic.com/)

Repository for br.noise.1.0, with all related files, can be found here: [https://github.com/guaguanco127/br.noise](https://github.com/guaguanco127/br.noise)  
Additional programs can be found here: [https://github.com/guaguanco127/br.max](https://github.com/guaguanco127/br.max)

These files were created with Max 9.

## Table of Contents

[About](#About)  
[Which file?](#Files)  
[What is an abstraction?](#Abstraction)  
[How To Install](#Install)  
[How To Use](#Use)  
[State outlet](#State)  
[Example Patch](#Example)  
[Credits](#Credits)



## <a name="About"></a>About

A noise generator for Max/MSP, built in gen~. Seven noise colours come from one random source, plus a Grey amount that shapes any of them with the equal-loudness curve. One Color control sweeps from dark to bright, and every in-between value is a smooth blend of the two neighbouring colours at the same loudness.

| Feature | What it does |
|---|---|
| Seven colours on one control | 0 red, 1 pink, 2 green, 3 white, 4 black, 5 blue, 6 violet, ordered dark to bright |
| Smooth blends | In-between values blend the two neighbours, and the loudness stays put across the whole sweep |
| Grey | A filter on whichever colour you pick: the equal-loudness curve, the way VCV Rack's Noise module sounds |
| Level-matched | Every colour, blend and grey amount sits at about -20 dBFS RMS in the audible band |
| Any sample rate | Every filter corner is set in Hz and worked out from the sample rate, so it sounds the same at 44.1, 48 or 96 kHz |
| On/Off | A 20 ms fade; when off, nothing is computed |

**One source, cheap filters:** Every colour is white noise with a different tilt, so they all come from one random source plus a few small filters. All of them run every sample (the whole thing is light), and the controls only pick the mix, so a sweep never clicks or jumps.

### The colours

**Red (0):** -6 dB per octave, deep rumble (also called brown or Brownian noise).

**Pink (1):** -3 dB per octave, equal energy in every octave, like steady rain. The most natural-sounding noise and the usual test signal.

**Green (2):** Mid-band noise centred near 500 Hz (a 200 Hz highpass and a 1.5 kHz lowpass on white), like a waterfall. The name comes from sleep and relaxation apps; there is no official definition.

**White (3):** Flat: the same energy at every frequency. Bright hiss.

**Black (4):** The same flat spectrum as white, but every level is equally likely (white's values are bell-shaped, with rare big peaks). It sounds almost the same as white, which is why it sits right next to it. This follows VCV Rack's definition; the name has no agreed meaning elsewhere.

**Blue (5):** +3 dB per octave, bright and thin.

**Violet (6):** +6 dB per octave, very bright, almost all treble.

### Grey

Grey is not a colour of its own but a filter: it shapes the chosen colour with the inverse A-weighting curve, so that every frequency sounds about equally loud to the ear. Grey 100 on white is grey noise. The curve follows the way VCV Rack's Noise module actually sounds, which was measured from a recording: the curve sits one octave higher than the textbook one, with a bump around 160 - 250 Hz, a dip at 4 - 8 kHz, a bright top and a steep cut below 160 Hz. On other colours it gives new shapes: grey pink, grey violet (violet tamed for the ear), and a boomy, boxy grey red.

### Controls

**On/Off:** 1 = noise, 0 = silent. A 20 ms fade; when off, br.noise stops computing. The default is On.

**Color:** 0 to 6: 0 red, 1 pink, 2 green, 3 white, 4 black, 5 blue, 6 violet. Whole numbers are pure colours; in-between values blend the two neighbours (1.5 is half pink, half green). Glides 10 ms inside gen~. The default is 3 (white).

**Grey:** 0 to 100 %. How much of the grey curve shapes the chosen colour: 0 is the plain colour, 100 is fully grey-shaped. Each colour gets its own make-up gain, so turning Grey up never jumps in loudness. Glides 10 ms inside gen~. The default is 0.

## <a name="Files"></a>Which file?

Both files have the same inlets and outlets in the same order (the .ui adds State as its last outlet), so either swaps in without rewiring:

| File | What it is |
|---|---|
| br.noise.1.0 | The plain object, no UI. Control inlets take numbers or signals. Outlet: Noise |
| br.noise.ui.1.0 | The same noise generator with controls and a State outlet, ready for a [bpatcher]. Controls take numbers |
| _br.noise.example.1.0 | Example patch: open this first |

br.noise.ui.1.0 contains br.noise.1.0, so keep both files together. Open br.noise.ui.1.0 in patching mode to see how it is built.

## <a name="Abstraction"></a>What is an Abstraction?

An abstraction is a subpatcher that is saved as an external file, and can be used just like a standard Max object. As long as your abstraction can be found in the Max file path, you can type its name into a new object box and it will be loaded directly into your patch.

By saving your logic in an abstraction, you can create modules that can be used in future work with little or no additional programming. This allows you to parlay your Max knowledge into more efficient work in the future, and will help you create programming systems that are modular and easier to maintain.

## <a name="Install"></a>How To Install

1. Make sure you have Max 9 installed in your computer. And, make sure you are using a Max patch that is inside of a folder.

2. Copy br.noise.1.0.maxpat and br.noise.ui.1.0.maxpat into the same folder as the Max patch you are using (br.noise.ui.1.0 uses br.noise.1.0).

3. For the version with controls, create a bpatcher object. Then, go inside of its inspector, select "choose" next to "Patcher File" and select br.noise.ui.1.0.maxpat. Size the bpatcher to 160 x 82 to show all of the controls.

4. For the plain object, create an object called br.noise.1.0 ([br.noise.1.0], do not include brackets) and control it through its inlets (see below).

## <a name="Use"></a>How To Use

Every control has its own inlet, in the order listed below. On br.noise.ui.1.0, sending a value to an inlet moves its on-screen control too, so the display always matches the sound. On br.noise.1.0, every control inlet also takes a signal (Float/Int below = Signal too), so an LFO into Color sweeps through the colours. Values outside a control's range are limited to that range. Hover over an inlet or outlet in Max to see its range and default.

| Inlet | Control | Type | Range | Default |
|---|---|---|---|---|
| 1 | On/Off | Int | 0 / 1 | 1 |
| 2 | Color | Float | 0 - 6 (0 red, 1 pink, 2 green, 3 white, 4 black, 5 blue, 6 violet) | 3 |
| 3 | Grey | Float | 0 - 100 % | 0 |

| Outlet | Name | Type |
|---|---|---|
| 1 | Noise: mono, about -20 dBFS RMS | Signal |
| 2 | State (br.noise.ui.1.0 only): the settings as named messages, see [State outlet](#State) | Message |

**Ideas:**  
- Stereo: use two br.noise objects, one per side. Each has its own random source, so the two sides are independent (wide), not a copy.  
- Masking and sleep sounds: try pink, green or grey pink, low in the mix.  
- Sweep the colour with a slow LFO into the Color inlet of the plain object, for evolving noise.  
- br.noise has no volume control: put a [live.gain~] or [*~] after it.

## <a name="State"></a>State outlet

The last outlet of br.noise.ui.1.0 (State) sends the current settings as named messages the moment they change, for example `on 1`, `color 1.5`, `grey 50.`. Use it to keep a display, Mira or another patch in sync. Pick them out by name with [route on color grey], not by position, so your patch keeps working if a later version adds controls. Repeats are filtered out.

| Message | Type | Range |
|---|---|---|
| on | Int | 0 = off, 1 = on |
| color | Float | 0 to 6 (0 red, 1 pink, 2 green, 3 white, 4 black, 5 blue, 6 violet) |
| grey | Float | %, 0 to 100 |

Each message carries the same value its inlet takes, so a State message can go straight back into an inlet. The example patch has a State outlet tab that shows this. The plain br.noise.1.0 has no State outlet: whatever drives it already knows the values.

## <a name="Example"></a>Example Patch

Open _br.noise.example.1.0.maxpat (keep it in the same folder as both br.noise files). The first page introduces br.noise; the tabs at the top hold the examples. Turn on the audio with the toggle, then raise the gain slider, which starts muted.

- **noise:** br.noise.ui with a button for every colour and a spectrum view: watch the tilt change as you sweep the Color dial. Turn Grey up to hear the equal-loudness shape on any colour.  
- **plain object:** br.noise.1.0 with no UI, set by number boxes (Color 1.5 = half pink, half green; Grey 50). Inlets left unconnected sit at their defaults.  
- **State outlet:** The noise tab's settings, read by name with [route] into number boxes. Move a dial and its number follows.

## <a name="Credits"></a>Credits

Every filter is a trapezoidal (topology-preserving transform) one-pole or state-variable filter after Andrew Simper, Cytomic, "Solving the continuous SVF equations using trapezoidal integration and equivalent currents" (2013).

The black and grey definitions follow VCV Rack's Fundamental Noise module (VCV, Andrew Belt). Grey is the inverse of the A-weighting curve (IEC 61672), shifted up one octave to match how the VCV module sounds, measured from a recording; the filters that draw it are original to br.noise.
