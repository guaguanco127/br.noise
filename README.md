# Max/MSP Patches, Abstractions, Externals, RNBO and VSTs

## br.noise.1.0



By Brian Riordan  
guaguanco127 [at] gmail [dot] com  
brianriordanmusic [at] gmail [dot] com  
[https://www.brianriordanmusic.com/](https://www.brianriordanmusic.com/)

Repository for br.noise.1.0, with all related files, can be found here: [https://github.com/guaguanco127/br.noise](https://github.com/guaguanco127/br.noise)  
Additional programs can be found here: [https://github.com/guaguanco127/br.max](https://github.com/guaguanco127/br.max)

These files were created with Max 9, or RNBO.

## Links

[About](#About)  
[State outlet](#State)  
[Max/MSP Abstraction](https://github.com/guaguanco127/br.noise/tree/main/MaxMSP%20Abstraction) To use as an abstraction within Max/MSP  
[Max/MSP RNBO for External or VST](https://github.com/guaguanco127/br.noise/tree/main/RNBO%20Patchers%20for%20External%20or%20VST) To build your own Max external or VST/AU plugin, or to reuse the code in your own RNBO patches (needs RNBO)  

You can use it as an abstraction within Max/MSP. With RNBO you can also build your own Max external or plugin from the included RNBO patch.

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

The example patch (_br.noise.example.1.0.maxpat) has buttons for every colour, a spectrum view to watch the tilt change, plus a plain object tab and a State outlet tab.

## <a name="State"></a>State outlet

The last outlet of br.noise.ui.1.0 (State) sends the current settings as named messages the moment they change, for example `on 1`, `color 1.5`, `grey 50.`. Use it to keep a display, Mira or another patch in sync. Pick them out by name with [route on color grey], not by position, so your patch keeps working if a later version adds controls. Repeats are filtered out.

| Message | Type | Range |
|---|---|---|
| on | Int | 0 = off, 1 = on |
| color | Float | 0 to 6 (0 red, 1 pink, 2 green, 3 white, 4 black, 5 blue, 6 violet) |
| grey | Float | %, 0 to 100 |

Each message carries the same value its inlet takes, so a State message can go straight back into an inlet. The example patch has a State outlet tab that shows this.

## <a name="Credits"></a>Credits

Every filter is a trapezoidal (topology-preserving transform) one-pole or state-variable filter after Andrew Simper, Cytomic, "Solving the continuous SVF equations using trapezoidal integration and equivalent currents" (2013).

The black and grey definitions follow VCV Rack's Fundamental Noise module (VCV, Andrew Belt). Grey is the inverse of the A-weighting curve (IEC 61672), shifted up one octave to match how the VCV module sounds, measured from a recording; the filters that draw it are original to br.noise.
