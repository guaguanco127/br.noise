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
        "openrect": [ 85.0, 104.0, 106.0, 82.0 ],
        "openrectmode": 0,
        "openinpresentation": 1,
        "devicewidth": 106.0,
        "description": "br.noise.ui.1.0 -- Created by Brian Riordan, guaguanco127@gmail.com -- https://github.com/guaguanco127/ -- Credits: every filter is a trapezoidal (TPT) one-pole or state-variable filter after Andrew Simper, Cytomic; grey follows the inverse A-weighting curve (IEC 61672) shifted up one octave, measured from VCV Rack Fundamental Noise.",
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
                    "patching_rect": [ 420.0, 15.0, 1244.0, 47.0 ],
                    "text": "br.noise.ui.1.0 -- Created by Brian Riordan, guaguanco127@gmail.com\nhttps://github.com/guaguanco127/\nCredits: every filter is a trapezoidal (TPT) one-pole or state-variable filter after Andrew Simper, Cytomic. Grey follows the inverse A-weighting curve (IEC 61672) shifted up one octave, as measured from VCV Rack Fundamental Noise."
                }
            },
            {
                "box": {
                    "comment": "On/Off (Int) 0/1. 1 = noise, 0 = silent (20 ms fade, then nothing is computed). Default 1",
                    "id": "obj-i1",
                    "index": 1,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 15.0, 15.0, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "comment": "Color (Float) 0 - 6. 0 red, 1 pink, 2 green, 3 white, 4 black, 5 blue, 6 violet; in-between values blend the two neighbours at the same loudness. Default 3",
                    "id": "obj-i2",
                    "index": 2,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 90.0, 15.0, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "comment": "Grey (Float) 0 - 100 %. How much of the grey (equal-loudness) curve shapes the chosen colour; 100 on white = grey noise. Default 0",
                    "id": "obj-i3",
                    "index": 3,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 165.0, 15.0, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-c0",
                    "maxclass": "live.text",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 15.0, 60.0, 46.0, 16.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 55.0, 2.0, 46.0, 16.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_enum": [ "val1", "val2" ],
                            "parameter_initial": [ 1 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "On/Off",
                            "parameter_mmax": 1,
                            "parameter_modmode": 0,
                            "parameter_shortname": "On/Off",
                            "parameter_type": 2
                        }
                    },
                    "text": "Off",
                    "texton": "On",
                    "varname": "On/Off"
                }
            },
            {
                "box": {
                    "activeneedlecolor": [ 1.0, 1.0, 1.0, 1.0 ],
                    "id": "obj-c1",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 90.0, 55.0, 48.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 6.0, 26.0, 48.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_initial": [ 3.0 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "Color",
                            "parameter_mmax": 6.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Color",
                            "parameter_type": 0,
                            "parameter_unitstyle": 1
                        }
                    },
                    "textcolor": [ 1.0, 1.0, 1.0, 1.0 ],
                    "varname": "Color"
                }
            },
            {
                "box": {
                    "activeneedlecolor": [ 1.0, 1.0, 1.0, 1.0 ],
                    "id": "obj-c2",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 165.0, 55.0, 48.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 54.0, 26.0, 48.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_initial": [ 0.0 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "Grey",
                            "parameter_mmax": 100.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Grey",
                            "parameter_type": 0,
                            "parameter_unitstyle": 5
                        }
                    },
                    "textcolor": [ 1.0, 1.0, 1.0, 1.0 ],
                    "varname": "Grey"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-t0",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "int", "int" ],
                    "patching_rect": [ 15.0, 115.0, 54.0, 22.0 ],
                    "text": "t i i"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-ch0",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "int", "int" ],
                    "patching_rect": [ 15.0, 175.0, 70.0, 22.0 ],
                    "text": "change 0"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-p0",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 15.0, 245.0, 100.0, 22.0 ],
                    "text": "prepend on"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-t1",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "float", "float" ],
                    "patching_rect": [ 90.0, 115.0, 54.0, 22.0 ],
                    "text": "t f f"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-ch1",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "int", "int" ],
                    "patching_rect": [ 90.0, 205.0, 70.0, 22.0 ],
                    "text": "change 0."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-p1",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 90.0, 275.0, 100.0, 22.0 ],
                    "text": "prepend color"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-t2",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "float", "float" ],
                    "patching_rect": [ 165.0, 115.0, 54.0, 22.0 ],
                    "text": "t f f"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-ch2",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "int", "int" ],
                    "patching_rect": [ 165.0, 175.0, 70.0, 22.0 ],
                    "text": "change 0."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-p2",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 165.0, 245.0, 100.0, 22.0 ],
                    "text": "prepend grey"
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
                    "patching_rect": [ 15.0, 330.0, 180.0, 22.0 ],
                    "text": "br.noise.1.0"
                }
            },
            {
                "box": {
                    "comment": "Noise (Signal) mono, about -20 dBFS RMS for every colour",
                    "id": "obj-o1",
                    "index": 1,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 15.0, 400.0, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "comment": "State (Message): on, color, grey <%>, sent the moment a control changes. Pick them out by name: [route on color grey]",
                    "id": "obj-state",
                    "index": 2,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 300.0, 400.0, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-why",
                    "linecount": 3,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 15.0, 450.0, 516.0, 47.0 ],
                    "text": "[br.noise.1.0] is the real object: the gen~ lives inside it. This file adds the controls and the State outlet: each control goes [t] -> the core, and [change] -> [prepend <name>] -> State (last outlet)."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 420.0, 120.0, 60.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 2.0, 0.0, 60.0, 20.0 ],
                    "text": "noise",
                    "textcolor": [ 1.0, 1.0, 1.0, 1.0 ]
                }
            },
            {
                "box": {
                    "annotation": "br.noise.ui.1.0 -- Created by Brian Riordan, guaguanco127@gmail.com -- https://github.com/guaguanco127/ -- Credits: every filter is a trapezoidal (TPT) one-pole or state-variable filter after Andrew Simper, Cytomic; grey follows the inverse A-weighting curve (IEC 61672) shifted up one octave, measured from VCV Rack Fundamental Noise.",
                    "background": 1,
                    "bgcolor": [ 0.0, 0.0, 0.0, 1.0 ],
                    "bordercolor": [ 0.0, 0.0, 0.0, 1.0 ],
                    "hint": "br.noise.ui.1.0 -- Created by Brian Riordan, guaguanco127@gmail.com -- https://github.com/guaguanco127/ -- Credits: every filter is a trapezoidal (TPT) one-pole or state-variable filter after Andrew Simper, Cytomic; grey follows the inverse A-weighting curve (IEC 61672) shifted up one octave, measured from VCV Rack Fundamental Noise.",
                    "id": "obj-panel",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 420.0, 180.0, 128.0, 60.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 0.0, 0.0, 160.0, 82.0 ],
                    "rounded": 7
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-t0", 0 ],
                    "source": [ "obj-c0", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-t1", 0 ],
                    "source": [ "obj-c1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-t2", 0 ],
                    "source": [ "obj-c2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-p0", 0 ],
                    "source": [ "obj-ch0", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-p1", 0 ],
                    "source": [ "obj-ch1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-p2", 0 ],
                    "source": [ "obj-ch2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-o1", 0 ],
                    "source": [ "obj-core", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-c0", 0 ],
                    "source": [ "obj-i1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-c1", 0 ],
                    "source": [ "obj-i2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-c2", 0 ],
                    "source": [ "obj-i3", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-state", 0 ],
                    "source": [ "obj-p0", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-state", 0 ],
                    "source": [ "obj-p1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-state", 0 ],
                    "source": [ "obj-p2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-ch0", 0 ],
                    "source": [ "obj-t0", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-core", 0 ],
                    "source": [ "obj-t0", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-ch1", 0 ],
                    "source": [ "obj-t1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-core", 1 ],
                    "source": [ "obj-t1", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-ch2", 0 ],
                    "source": [ "obj-t2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-core", 2 ],
                    "source": [ "obj-t2", 1 ]
                }
            }
        ]
    }
}