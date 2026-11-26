# Max/MSP RNBO Patch for External Creation: br.noise.rnbo.1.0  
   
By Brian Riordan  
guaguanco127 [at] gmail [dot] com  
brianriordanmusic [at] gmail [dot] com  
[https://www.brianriordanmusic.com/](https://www.brianriordanmusic.com/)

Repository for br.noise.1.0, with all related files, can be found here: [https://github.com/guaguanco127/br.noise](https://github.com/guaguanco127/br.noise)  
Additional programs can be found here: [https://github.com/guaguanco127/br.max](https://github.com/guaguanco127/br.max)

These files were created with Max 9 and RNBO.

## Table of Contents 

[About](#About)   
[What is an External for Max/MSP?](#External)  
[How To Export as a Max/MSP External](#Export)  
[A Note on VST and AU Plugins](#VST)  
[Credits](#Credits) 

## <a name="About"></a>About

A noise generator: seven colours from one random source (0 red, 1 pink, 2 green, 3 white, 4 black, 5 blue, 6 violet, ordered dark to bright, smooth level-matched blends in between) plus a Grey amount that shapes any of them with the equal-loudness curve.

Inside [rnbo~], On, Color and Grey are params, and inlets 1 to 3 set the same params, so the external has the same inlets and outlet as the plain abstraction br.noise.1.0: On/Off, Color, Grey / Noise. Grey is in %, as on the abstraction. The gen~ code inside is the same as br.noise.1.0, so you can also copy it into your own RNBO patches. To try it, turn on the audio, raise the gain (it starts at -70 dB) and set the params with the attrui controls.

There is no State output: whatever drives the external or plugin already knows the values, and in a DAW they are normal plugin parameters.

## <a name="External"></a>What is an External for Max/MSP?

An external is a type of object that does not come with your Max/MSP library. Unlike the typical objects that you can call on all versions of Max/MSP, an external must be installed on the user's computer a specific way. 

## <a name="Export"></a>How To Export as a Max/MSP External

1. Make sure Max 9 is installed on your computer, and that you have an RNBO license.

2. Open br.noise.rnbo.1.0.maxpat.

3. Double-click the [rnbo~] object while the patch is locked.

4. Click "Show Export Sidebar" on the right-hand side.

5. Select "Max External Export".

6. Name the object br.noise.1.0~ and export.

**Keep the ~ at the end of the name.** Without it, the external has exactly the same name as the abstraction br.noise.1.0, and Max loads whichever one it finds first, so you can't be sure which one you're using. The ~ also follows the Max convention for objects that process audio. Any other name is fine as long as it isn't the name of an abstraction you also use.

7. Copy the exported .mxo (Mac) or .mxe64 (Windows) into a folder on Max's search path, for example Documents/Max 9/Externals, and add that folder in Options > File Preferences if it isn't listed. Then create an object called br.noise.1.0~ in any patch. It has the same inlets and outlet as the plain abstraction br.noise.1.0, except that the controls take numbers only.

## <a name="VST"></a>A Note on VST and AU Plugins

RNBO can also export this patch as a VST3 or AU plugin (Export Sidebar > Audio Plugin Export). The three params become the plugin's parameters, so you can use the same noise generator as an instrument or utility in your DAW.

## <a name="Credits"></a>Credits

Every filter is a trapezoidal (topology-preserving transform) one-pole or state-variable filter after Andrew Simper, Cytomic, "Solving the continuous SVF equations using trapezoidal integration and equivalent currents" (2013).

The black and grey definitions follow VCV Rack's Fundamental Noise module (VCV, Andrew Belt). Grey is the inverse of the A-weighting curve (IEC 61672), shifted up one octave to match how the VCV module sounds, measured from a recording; the filters that draw it are original to br.noise.
