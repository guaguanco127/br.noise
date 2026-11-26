{
    "patcher": {
        "fileversion": 1,
        "appversion": {
            "major": 9,
            "minor": 1,
            "revision": 4,
            "architecture": "x64",
            "modernui": 1
        },
        "classnamespace": "box",
        "rect": [ 85.0, 104.0, 1000.0, 640.0 ],
        "description": "_br.noise.example.1.0 -- Created by Brian Riordan, guaguanco127@gmail.com -- https://github.com/guaguanco127/ -- Credits: every filter is a trapezoidal (TPT) one-pole or state-variable filter after Andrew Simper, Cytomic; grey follows the inverse A-weighting curve (IEC 61672) shifted up one octave, measured from VCV Rack Fundamental Noise.",
        "showontab": 1,
        "boxes": [
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-signature",
                    "linecount": 3,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 620.0, 15.0, 1244.0, 47.0 ],
                    "text": "_br.noise.example.1.0 -- Created by Brian Riordan, guaguanco127@gmail.com\nhttps://github.com/guaguanco127/\nCredits: every filter is a trapezoidal (TPT) one-pole or state-variable filter after Andrew Simper, Cytomic. Grey follows the inverse A-weighting curve (IEC 61672) shifted up one octave, as measured from VCV Rack Fundamental Noise."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 24.0,
                    "id": "obj-2",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 15.0, 15.0, 300.0, 33.0 ],
                    "text": "br.noise"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-3",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 15.0, 57.0, 564.0, 33.0 ],
                    "text": "Seven noise colours from one gen~ noise source: red, pink, green, white, black, blue, violet, plus a Grey amount that shapes any of them with the equal-loudness curve."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-4",
                    "linecount": 3,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 15.0, 115.0, 504.0, 47.0 ],
                    "text": "Two files, same inlets in the same order. br.noise.ui.1.0 has the controls and the State outlet (load it in a bpatcher); br.noise.1.0 is the plain object, no UI: its inlets take numbers or signals."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-5",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 15.0, 185.0, 560.0, 20.0 ],
                    "text": "Outlets: Noise (mono), and on the .ui the State outlet (last)."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-6",
                    "linecount": 4,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 15.0, 230.0, 560.0, 60.0 ],
                    "text": "Tabs:\n  noise: the .ui, with buttons for every colour\n  plain object: the same noise from br.noise.1.0, set by numbers\n  State outlet: the noise tab's settings read by name"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-7",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 15.0, 300.0, 560.0, 20.0 ],
                    "text": "Outputs start muted at -70 dB: turn on audio, then raise the slider slowly."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-8",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 15.0, 325.0, 300.0, 20.0 ],
                    "text": "By Brian Riordan. github.com/guaguanco127"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-tab1",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 4,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 85.0, 130.0, 1000.0, 614.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 18.0,
                                    "id": "obj-1",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 15.0, 15.0, 150.0, 27.0 ],
                                    "text": "noise"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-2",
                                    "linecount": 4,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 15.0, 51.0, 290.0, 60.0 ],
                                    "text": "br.noise.ui: pick a colour with the Color dial or the buttons. Whole numbers are pure colours; in-between values blend the two neighbours at the same loudness."
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-3",
                                    "linecount": 5,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 15.0, 135.0, 228.0, 74.0 ],
                                    "text": "Colours run dark to bright: 0 red (rumble), 1 pink (rain), 2 green (mid-band, a waterfall), 3 white (hiss), 4 black (sounds like white), 5 blue, 6 violet (very bright)."
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-4",
                                    "linecount": 5,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 15.0, 219.0, 220.0, 74.0 ],
                                    "text": "Grey: shapes the chosen colour with the equal-loudness curve (bump around 200 Hz, dip at 4-8 kHz, steep cut at 160 Hz). Grey 100 on white = grey noise."
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-5",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 15.0, 303.0, 290.0, 33.0 ],
                                    "text": "On/Off fades 20 ms; when off, br.noise computes nothing."
                                }
                            },
                            {
                                "box": {
                                    "bgmode": 0,
                                    "border": 0,
                                    "clickthrough": 0,
                                    "enablehscroll": 0,
                                    "enablevscroll": 0,
                                    "id": "obj-ui",
                                    "lockeddragscroll": 0,
                                    "lockedsize": 0,
                                    "maxclass": "bpatcher",
                                    "name": "br.noise.ui.1.0.maxpat",
                                    "numinlets": 3,
                                    "numoutlets": 2,
                                    "offset": [ 0.0, 0.0 ],
                                    "outlettype": [ "signal", "" ],
                                    "patching_rect": [ 340.0, 110.0, 116.0, 81.0 ],
                                    "viewvisibility": 1
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-uic",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 505.0, 110.0, 120.0, 20.0 ],
                                    "text": "br.noise.ui.1.0"
                                }
                            },
                            {
                                "box": {
                                    "domain": [ 20.0, 20000.0 ],
                                    "id": "obj-after",
                                    "logfreq": 1,
                                    "maxclass": "spectroscope~",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 620.0, 230.0, 340.0, 160.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-ac",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 620.0, 205.0, 300.0, 20.0 ],
                                    "text": "spectrum, 20 Hz - 20 kHz (log): watch the tilt"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-ogain",
                                    "lastchannelcount": 0,
                                    "maxclass": "live.gain~",
                                    "numinlets": 2,
                                    "numoutlets": 5,
                                    "outlettype": [ "signal", "signal", "", "float", "list" ],
                                    "parameter_enable": 1,
                                    "patching_rect": [ 340.0, 230.0, 48.0, 136.0 ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_initial": [ -70.0 ],
                                            "parameter_initial_enable": 1,
                                            "parameter_longname": "Out noise",
                                            "parameter_mmax": 6.0,
                                            "parameter_mmin": -70.0,
                                            "parameter_modmode": 3,
                                            "parameter_shortname": "Out",
                                            "parameter_type": 0,
                                            "parameter_unitstyle": 4
                                        }
                                    },
                                    "varname": "out_noise"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-ogainc",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 395.0, 230.0, 200.0, 20.0 ],
                                    "text": "starts muted: raise slowly"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-otog",
                                    "maxclass": "toggle",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 395.0, 260.0, 24.0, 24.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-otogc",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 425.0, 260.0, 100.0, 20.0 ],
                                    "text": "audio on/off"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-odac",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 0,
                                    "patching_rect": [ 340.0, 380.0, 72.0, 22.0 ],
                                    "text": "dac~ 1 2"
                                }
                            },
                            {
                                "box": {
                                    "comment": "State of br.dehum (to the State outlet tab)",
                                    "id": "obj-state",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 570.0, 170.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-m0",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 340.0, 40.0, 40.0, 22.0 ],
                                    "text": "0"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 10.0,
                                    "id": "obj-mc0",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 340.0, 63.0, 45.0, 18.0 ],
                                    "text": "red"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-m1",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 385.0, 40.0, 40.0, 22.0 ],
                                    "text": "1"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 10.0,
                                    "id": "obj-mc1",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 385.0, 63.0, 45.0, 18.0 ],
                                    "text": "pink"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-m2",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 430.0, 40.0, 40.0, 22.0 ],
                                    "text": "2"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 10.0,
                                    "id": "obj-mc2",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 430.0, 63.0, 45.0, 18.0 ],
                                    "text": "green"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-m3",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 475.0, 40.0, 40.0, 22.0 ],
                                    "text": "3"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 10.0,
                                    "id": "obj-mc3",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 475.0, 63.0, 45.0, 18.0 ],
                                    "text": "white"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-m4",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 520.0, 40.0, 40.0, 22.0 ],
                                    "text": "4"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 10.0,
                                    "id": "obj-mc4",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 520.0, 63.0, 45.0, 18.0 ],
                                    "text": "black"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-m5",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 565.0, 40.0, 40.0, 22.0 ],
                                    "text": "5"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 10.0,
                                    "id": "obj-mc5",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 565.0, 63.0, 45.0, 18.0 ],
                                    "text": "blue"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-m6",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 610.0, 40.0, 40.0, 22.0 ],
                                    "text": "6"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 10.0,
                                    "id": "obj-mc6",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 610.0, 63.0, 45.0, 18.0 ],
                                    "text": "violet"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-mlab",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 340.0, 15.0, 300.0, 20.0 ],
                                    "text": "Color: click a colour (goes into inlet 2, the dial follows)"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-ui", 1 ],
                                    "source": [ "obj-m0", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-ui", 1 ],
                                    "source": [ "obj-m1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-ui", 1 ],
                                    "source": [ "obj-m2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-ui", 1 ],
                                    "source": [ "obj-m3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-ui", 1 ],
                                    "source": [ "obj-m4", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-ui", 1 ],
                                    "source": [ "obj-m5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-ui", 1 ],
                                    "source": [ "obj-m6", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-odac", 1 ],
                                    "source": [ "obj-ogain", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-odac", 0 ],
                                    "source": [ "obj-ogain", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-odac", 0 ],
                                    "source": [ "obj-otog", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-after", 0 ],
                                    "order": 0,
                                    "source": [ "obj-ui", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-ogain", 1 ],
                                    "order": 1,
                                    "source": [ "obj-ui", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-ogain", 0 ],
                                    "order": 2,
                                    "source": [ "obj-ui", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-state", 0 ],
                                    "source": [ "obj-ui", 1 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 15.0, 360.0, 80.0, 22.0 ],
                    "text": "p noise"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-tab2",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 4,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 0.0, 26.0, 1000.0, 614.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 18.0,
                                    "id": "obj-1",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 15.0, 15.0, 200.0, 27.0 ],
                                    "text": "plain object"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-2",
                                    "linecount": 5,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 15.0, 51.0, 242.0, 74.0 ],
                                    "text": "br.noise.1.0 is the noise generator with no dials: every control inlet goes straight into gen~, so it takes numbers or signals (an LFO into Color sweeps through the colours)."
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-3",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 15.0, 135.0, 290.0, 33.0 ],
                                    "text": "Unconnected inlets sit at the defaults: On, Color 3 (white), Grey 0."
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-4",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 15.0, 178.0, 290.0, 33.0 ],
                                    "text": "Color and Grey glide 10 ms inside gen~ and On/Off fades 20 ms, so typed jumps never click."
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-core",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 340.0, 140.0, 200.0, 22.0 ],
                                    "text": "br.noise.1.0"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-corec",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 340.0, 165.0, 320.0, 20.0 ],
                                    "text": "br.noise.1.0 (plain object): pink/green blend, half grey"
                                }
                            },
                            {
                                "box": {
                                    "domain": [ 20.0, 20000.0 ],
                                    "id": "obj-after",
                                    "logfreq": 1,
                                    "maxclass": "spectroscope~",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 620.0, 230.0, 340.0, 160.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-ac",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 620.0, 205.0, 300.0, 20.0 ],
                                    "text": "spectrum, 20 Hz - 20 kHz (log)"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-ogain",
                                    "lastchannelcount": 0,
                                    "maxclass": "live.gain~",
                                    "numinlets": 2,
                                    "numoutlets": 5,
                                    "outlettype": [ "signal", "signal", "", "float", "list" ],
                                    "parameter_enable": 1,
                                    "patching_rect": [ 340.0, 230.0, 48.0, 136.0 ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_initial": [ -70.0 ],
                                            "parameter_initial_enable": 1,
                                            "parameter_longname": "Out plain",
                                            "parameter_mmax": 6.0,
                                            "parameter_mmin": -70.0,
                                            "parameter_modmode": 3,
                                            "parameter_shortname": "Out",
                                            "parameter_type": 0,
                                            "parameter_unitstyle": 4
                                        }
                                    },
                                    "varname": "out_plain"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-ogainc",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 395.0, 230.0, 200.0, 20.0 ],
                                    "text": "starts muted: raise slowly"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-otog",
                                    "maxclass": "toggle",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 395.0, 260.0, 24.0, 24.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-otogc",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 425.0, 260.0, 100.0, 20.0 ],
                                    "text": "audio on/off"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-odac",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 0,
                                    "patching_rect": [ 340.0, 380.0, 72.0, 22.0 ],
                                    "text": "dac~ 1 2"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-l0",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 340.0, 40.0, 68.0, 20.0 ],
                                    "text": "On/Off"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-m0",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 340.0, 62.0, 70.0, 22.0 ],
                                    "text": "loadmess 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-n0",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 340.0, 90.0, 50.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-l1",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 410.0, 40.0, 68.0, 20.0 ],
                                    "text": "Color"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-m1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 410.0, 62.0, 80.0, 22.0 ],
                                    "text": "loadmess 1.5"
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "obj-n1",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 410.0, 90.0, 50.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-l2",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 480.0, 40.0, 68.0, 20.0 ],
                                    "text": "Grey"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-m2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 480.0, 62.0, 77.0, 22.0 ],
                                    "text": "loadmess 50"
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "obj-n2",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 480.0, 90.0, 50.0, 22.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-after", 0 ],
                                    "order": 0,
                                    "source": [ "obj-core", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-ogain", 1 ],
                                    "order": 1,
                                    "source": [ "obj-core", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-ogain", 0 ],
                                    "order": 2,
                                    "source": [ "obj-core", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-n0", 0 ],
                                    "source": [ "obj-m0", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-n1", 0 ],
                                    "source": [ "obj-m1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-n2", 0 ],
                                    "source": [ "obj-m2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-core", 0 ],
                                    "source": [ "obj-n0", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-core", 1 ],
                                    "source": [ "obj-n1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-core", 2 ],
                                    "source": [ "obj-n2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-odac", 1 ],
                                    "source": [ "obj-ogain", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-odac", 0 ],
                                    "source": [ "obj-ogain", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-odac", 0 ],
                                    "source": [ "obj-otog", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 105.0, 360.0, 110.0, 22.0 ],
                    "text": "p \"plain object\""
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-tab3",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 4,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 0.0, 26.0, 1000.0, 614.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "comment": "State from the dehum tab",
                                    "id": "obj-1",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 30.0, 95.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-2",
                                    "linecount": 3,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 30.0, 15.0, 510.0, 47.0 ],
                                    "text": "br.noise.ui sends its state out of its LAST outlet as named messages, the moment a control changes. [route] picks them out by name, so this keeps working if a later version adds controls."
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-3",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 70.0, 100.0, 200.0, 20.0 ],
                                    "text": "the noise tab"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-4",
                                    "maxclass": "newobj",
                                    "numinlets": 4,
                                    "numoutlets": 4,
                                    "outlettype": [ "", "", "", "" ],
                                    "patching_rect": [ 30.0, 135.0, 220.0, 22.0 ],
                                    "text": "route on color grey"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-s0",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 30.0, 170.0, 50.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-sl0",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 30.0, 195.0, 68.0, 20.0 ],
                                    "text": "on"
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "obj-s1",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 100.0, 170.0, 50.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-sl1",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 100.0, 195.0, 68.0, 20.0 ],
                                    "text": "color"
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "obj-s2",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 170.0, 170.0, 50.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-sl2",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 170.0, 195.0, 68.0, 20.0 ],
                                    "text": "grey"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 0 ],
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-s0", 0 ],
                                    "source": [ "obj-4", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-s1", 0 ],
                                    "source": [ "obj-4", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-s2", 0 ],
                                    "source": [ "obj-4", 2 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 15.0, 395.0, 128.0, 22.0 ],
                    "text": "p \"State outlet\""
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-tab3", 0 ],
                    "source": [ "obj-tab1", 0 ]
                }
            }
        ],
        "parameters": {
            "obj-tab1::obj-ogain": [ "Out noise", "Out", 0 ],
            "obj-tab1::obj-ui::obj-c0": [ "On/Off", "On/Off", 0 ],
            "obj-tab1::obj-ui::obj-c1": [ "Color", "Color", 0 ],
            "obj-tab1::obj-ui::obj-c2": [ "Grey", "Grey", 0 ],
            "obj-tab2::obj-ogain": [ "Out plain", "Out", 0 ],
            "parameterbanks": {
                "0": {
                    "index": 0,
                    "name": "",
                    "parameters": [ "-", "-", "-", "-", "-", "-", "-", "-" ],
                    "buttons": [ "-", "-", "-", "-", "-", "-", "-", "-" ]
                }
            },
            "inherited_shortname": 1
        },
        "autosave": 0
    }
}