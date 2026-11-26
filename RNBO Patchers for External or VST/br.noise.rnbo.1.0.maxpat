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
        "rect": [
            134.0,
            159.0,
            640.0,
            600.0
        ],
        "description": "br.noise.rnbo.1.0 -- Created by Brian Riordan, guaguanco127@gmail.com -- https://github.com/guaguanco127/",
        "autosave": 0,
        "boxes": [
            {
                "box": {
                    "id": "obj-signature",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        38.0,
                        15.0,
                        520.0,
                        33.0
                    ],
                    "text": "br.noise.rnbo.1.0 -- Created by Brian Riordan, guaguanco127@gmail.com\nhttps://github.com/guaguanco127/"
                }
            },
            {
                "box": {
                    "autosave": 1,
                    "id": "obj-7",
                    "inletInfo": {
                        "IOInfo": [
                            {
                                "type": "event",
                                "index": 1,
                                "tag": "in1",
                                "comment": "On/Off (Signal/Int) 0/1. 1 = noise, 0 = silent (20 ms fade, then nothing is computed). Default 1"
                            },
                            {
                                "type": "event",
                                "index": 2,
                                "tag": "in2",
                                "comment": "Color (Signal/Float) 0 - 6. 0 red, 1 pink, 2 green, 3 white, 4 black, 5 blue, 6 violet; in-between values blend the two neighbours at the same loudness. Default 3"
                            },
                            {
                                "type": "event",
                                "index": 3,
                                "tag": "in3",
                                "comment": "Grey (Signal/Float) 0 - 100 %. How much of the grey (equal-loudness) curve shapes the chosen colour; 100 on white = grey noise. Default 0"
                            }
                        ]
                    },
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 2,
                    "outletInfo": {
                        "IOInfo": [
                            {
                                "type": "signal",
                                "index": 1,
                                "tag": "out1",
                                "comment": "Noise (Signal) mono, about -20 dBFS RMS for every colour"
                            }
                        ]
                    },
                    "outlettype": [
                        "signal",
                        "list"
                    ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 4,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "rnbo",
                        "rect": [
                            100.0,
                            100.0,
                            720.0,
                            400.0
                        ],
                        "default_fontname": "Lato",
                        "title": "untitled",
                        "boxes": [
                            {
                                "box": {
                                    "fontname": "Lato",
                                    "fontsize": 12.0,
                                    "id": "obj-ein1",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        30.0,
                                        20.0,
                                        190.0,
                                        52.0
                                    ],
                                    "rnbo_classname": "in",
                                    "rnbo_extra_attributes": {
                                        "meta": ""
                                    },
                                    "rnbo_serial": 1,
                                    "rnbo_uniqueid": "in_obj-ein3",
                                    "text": "in 1 @comment \"On/Off (Signal/Int) 0/1. 1 = noise; 0 = silent (20 ms fade; then nothing is computed). Default 1\"",
                                    "linecount": 3
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Lato",
                                    "fontsize": 12.0,
                                    "id": "pOn",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        30.0,
                                        90.0,
                                        180.0,
                                        52.0
                                    ],
                                    "rnbo_classname": "param",
                                    "rnbo_extra_attributes": {
                                        "fromnormalized": "",
                                        "exponent": 1.0,
                                        "displayname": "",
                                        "ctlin": -1.0,
                                        "tonormalized": "",
                                        "steps": 2.0,
                                        "unit": "",
                                        "sendinit": 1,
                                        "meta": "",
                                        "displayorder": "-",
                                        "preset": 1
                                    },
                                    "rnbo_serial": 1,
                                    "rnbo_uniqueid": "On",
                                    "text": "param On 1 @min 0 @max 1 @enum Off On @order 1",
                                    "linecount": 3,
                                    "varname": "On"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Lato",
                                    "fontsize": 12.0,
                                    "id": "obj-ein2",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        250.0,
                                        20.0,
                                        190.0,
                                        52.0
                                    ],
                                    "rnbo_classname": "in",
                                    "rnbo_extra_attributes": {
                                        "meta": ""
                                    },
                                    "rnbo_serial": 3,
                                    "rnbo_uniqueid": "in_obj-ein5",
                                    "text": "in 2 @comment \"Color (Signal/Float) 0 - 6. 0 red; 1 pink; 2 green; 3 white; 4 black; 5 blue; 6 violet; in-between values blend the two neighbours at the same loudness. Default 3\"",
                                    "linecount": 3
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Lato",
                                    "fontsize": 12.0,
                                    "id": "pColor",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        250.0,
                                        90.0,
                                        180.0,
                                        52.0
                                    ],
                                    "rnbo_classname": "param",
                                    "rnbo_extra_attributes": {
                                        "enum": "",
                                        "fromnormalized": "",
                                        "exponent": 1.0,
                                        "displayname": "",
                                        "ctlin": -1.0,
                                        "tonormalized": "",
                                        "steps": 0.0,
                                        "unit": "",
                                        "sendinit": 1,
                                        "meta": "",
                                        "displayorder": "-",
                                        "preset": 1
                                    },
                                    "rnbo_serial": 2,
                                    "rnbo_uniqueid": "Color",
                                    "text": "param Color 3 @min 0.0 @max 6.0 @order 2",
                                    "linecount": 3,
                                    "varname": "Color"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Lato",
                                    "fontsize": 12.0,
                                    "id": "obj-ein3",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        470.0,
                                        20.0,
                                        190.0,
                                        52.0
                                    ],
                                    "rnbo_classname": "in",
                                    "rnbo_extra_attributes": {
                                        "meta": ""
                                    },
                                    "rnbo_serial": 6,
                                    "rnbo_uniqueid": "in_obj-ein8",
                                    "text": "in 3 @comment \"Grey (Signal/Float) 0 - 100 %. How much of the grey (equal-loudness) curve shapes the chosen colour; 100 on white = grey noise. Default 0\"",
                                    "linecount": 3
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Lato",
                                    "fontsize": 12.0,
                                    "id": "pGrey",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        470.0,
                                        90.0,
                                        180.0,
                                        52.0
                                    ],
                                    "rnbo_classname": "param",
                                    "rnbo_extra_attributes": {
                                        "enum": "",
                                        "fromnormalized": "",
                                        "exponent": 1.0,
                                        "displayname": "",
                                        "ctlin": -1.0,
                                        "tonormalized": "",
                                        "steps": 0.0,
                                        "unit": "",
                                        "sendinit": 1,
                                        "meta": "",
                                        "displayorder": "-",
                                        "preset": 1
                                    },
                                    "rnbo_serial": 3,
                                    "rnbo_uniqueid": "Grey",
                                    "text": "param Grey 0 @min 0.0 @max 100.0 @order 3",
                                    "linecount": 3,
                                    "varname": "Grey"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Lato",
                                    "fontsize": 12.0,
                                    "id": "obj-gen",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "signal"
                                    ],
                                    "patching_rect": [
                                        30.0,
                                        190.0,
                                        620.0,
                                        23.0
                                    ],
                                    "text": "gen~ @title br.noise.1.0",
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 4,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "dsp.gen",
                                        "rect": [
                                            100.0,
                                            100.0,
                                            1361.0,
                                            800.0
                                        ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "id": "obj-in1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        20.0,
                                                        20.0,
                                                        216.0,
                                                        22.0
                                                    ],
                                                    "text": "in 1 @comment On/off 0/1 @default 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "id": "obj-in2",
                                                    "linecount": 3,
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        540.5,
                                                        20.0,
                                                        200.0,
                                                        49.0
                                                    ],
                                                    "text": "in 2 @comment Color 0 red 1 pink 2 green 3 white 4 black 5 blue 6 violet @default 3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "id": "obj-in3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        1061.0,
                                                        20.0,
                                                        250.0,
                                                        22.0
                                                    ],
                                                    "text": "in 3 @comment Grey % 0 to 100 @default 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "code": "// br.noise.1.0 -- seven noise colours from ONE noise source, plus grey as a filter on any of them\n// Created by Brian Riordan, guaguanco127@gmail.com -- https://github.com/guaguanco127/\n// MUST MATCH: the core, the UI by reference and the RNBO host embed this same code\n// in1 on/off 1 on, 0 off: 20 ms fade, then nothing is computed until it is turned back on\n// in2 color 0..6: 0 red, 1 pink, 2 green, 3 white, 4 black, 5 blue, 6 violet.\n//     Ordered dark -> bright; in-between values blend the two neighbours at the same loudness\n// in3 grey % 0..100: how much of the grey (equal-loudness) curve shapes the chosen colour\n// out1 noise, about -20 dBFS RMS in the audible band for every colour and grey amount\n//\n// How it works: every colour is white noise with a different tilt, so all of them come from one\n// random source plus cheap filters, and the inputs only pick the mix.\n//   red    = white through a 20 Hz lowpass (-6 dB per octave above)\n//   pink   = white through 7 shelving sections, 10 Hz .. 10 kHz (-3 dB per octave)\n//   green  = white through a 200 Hz highpass and a 1.5 kHz lowpass: mid-band noise near 500 Hz\n//            (the sleep-app 'green noise'; there is no official definition)\n//   white  = sum of 4 random numbers: bell-shaped values, flat spectrum\n//   black  = ONE random number: the same flat spectrum, every level equally likely (VCV's definition)\n//   blue   = pink, sample-to-sample difference (+3 dB per octave)\n//   violet = white, sample-to-sample difference (+6 dB per octave)\n//   grey   = the inverse A-weighting (equal-loudness) curve moved up one octave, the way VCV Rack's\n//            Noise module sounds: boost around 160-250 Hz, dip at 4-8 kHz, steep cut at 160 Hz\n// Samplerate-fluid: every corner is in Hz and its coefficient is worked out from samplerate\n// (cached below), so the colours sound the same at 44.1, 48 or 96 kHz.\n// Every filter is a trapezoidal (TPT) one-pole or state-variable filter (after Andrew Simper, Cytomic).\n\n// ---- coefficient cache (recomputed only when samplerate changes) ----\nHistory sr_seen(0);\nHistory g_red(0);\nHistory g0(0); History g1(0); History g2(0); History g3(0); History g4(0); History g5(0); History g6(0);\nHistory k0(1); History k1(1); History k2(1); History k3(1); History k4(1); History k5(1); History k6(1);\nHistory pk_c(0);\nHistory diff_gain(0);\nHistory level(1);\nHistory smooth_a(0);\nHistory fade_step(0);\nHistory gn_hg(0); History gn_hk(0); History gn_hd(1); History gn_lg(0); History gn_lk(0); History gn_ld(1);\nHistory bv_g(0); History bv_k(0); History bv_d(1);\nHistory gy_g(0); History gy_k1(1); History gy_k2(1);\nHistory gy_hg(0); History gy_hk1(0); History gy_hd1(1); History gy_hk2(0); History gy_hd2(1);\nHistory gy_hk3(0); History gy_hd3(1); History gy_hk4(0); History gy_hd4(1);\nHistory gy_fg(0); History gy_fk1(0); History gy_fd1(1); History gy_fk2(0); History gy_fd2(1);\nHistory gy_zz(0); History gy_fn(1);\nHistory gy_lg(0); History gy_ld(1);\n// ---- filter state ----\nHistory s_red(0);\nHistory s0(0); History s1(0); History s2(0); History s3(0); History s4(0); History s5(0); History s6(0);\nHistory wh1(0); History wh2(0); History wh3(0); History wh4(0);\nHistory bk1(0);\nHistory pr1(0); History pr2(0);\nHistory pf1(0); History pf2(0); History pf3(0);\nHistory gn_ha(0); History gn_hb(0); History gn_la(0); History gn_lb(0);\nHistory bl_a(0); History bl_b(0); History vl_a(0); History vl_b(0);\nHistory gy_a1(0); History gy_a2(0);\nHistory gy_h1a(0); History gy_h1b(0); History gy_h2a(0); History gy_h2b(0);\nHistory gy_h3a(0); History gy_h3b(0); History gy_h4a(0); History gy_h4b(0);\nHistory gy_f1a(0); History gy_f1b(0); History gy_f2a(0); History gy_f2b(0);\nHistory gy_x1(0); History gy_x2(0);\nHistory gy_la(0); History gy_lb(0);\nHistory color_smooth(3);\nHistory grey_smooth(0);\nHistory on_smooth(0);   // starts at 0: fades in at load, so a patch saved Off never blips\n\n// ---- coefficients: only when samplerate changes ----\ntop = 0; t = 0; p = 0; q = 0; fref = 0; w = 0; tt = 0; qa = 0; qb = 0; qr = 0; z = 0;   // locals used inside the if must exist before it\nif (samplerate != sr_seen) {\n\ttop = samplerate * 0.49;   // keep every corner below Nyquist\n\t// TPT one-pole: G = g / (1 + g), g = tan(pi * f / samplerate)\n\tt = tan(pi * 20 / samplerate);  g_red = t / (1 + t);   // red: lowpass at 20 Hz\n\t// pink: 7 pole/zero pairs, poles 10 Hz .. 10 kHz (2 per decade), each zero 10^0.25 above its pole.\n\t// Each pair falls 6 dB/oct between pole and zero, then is flat: averaged, -3 dB/oct.\n\t// k = tan(pole) / tan(zero) keeps each zero at its true Hz at any samplerate.\n\tp = tan(pi * min(10, top) / samplerate);      g0 = p / (1 + p);  k0 = p / tan(pi * min(17.7828, top) / samplerate);\n\tp = tan(pi * min(31.6228, top) / samplerate); g1 = p / (1 + p);  k1 = p / tan(pi * min(56.2341, top) / samplerate);\n\tp = tan(pi * min(100, top) / samplerate);     g2 = p / (1 + p);  k2 = p / tan(pi * min(177.828, top) / samplerate);\n\tp = tan(pi * min(316.228, top) / samplerate); g3 = p / (1 + p);  k3 = p / tan(pi * min(562.341, top) / samplerate);\n\tp = tan(pi * min(1000, top) / samplerate);    g4 = p / (1 + p);  k4 = p / tan(pi * min(1778.28, top) / samplerate);\n\tp = tan(pi * min(3162.28, top) / samplerate); g5 = p / (1 + p);  k5 = p / tan(pi * min(5623.41, top) / samplerate);\n\tp = tan(pi * min(10000, top) / samplerate);   g6 = p / (1 + p);  k6 = p / tan(pi * min(17782.8, top) / samplerate);\n\t// pink top fix: near Nyquist the shelving sections fall too early (-2.7 dB at 16 kHz at 48 kHz, none at 96 kHz).\n\t// A 3-tap boost (-c, 1 + 2c, -c) lifts the top back; c fitted per samplerate in a Python sim: 0.145 at 44.1,\n\t// 0.12 at 48, 0 from ~67 kHz up.\n\tpk_c = clamp(0.12 - (samplerate - 48000) * 0.0000064, 0, 0.2);\n\t// blue/violet = sample-to-sample difference (+6 dB/oct). Its level grows with samplerate,\n\t// so scale by samplerate to keep the same loudness at any rate.\n\tdiff_gain = samplerate / (2 * pi * 1000);\n\t// white noise spreads the same power over a wider band at higher rates (quieter in\n\t// the audible part), so lift everything by sqrt(samplerate / 48000).\n\tlevel = sqrt(samplerate / 48000);\n\tsmooth_a = exp(-1 / (0.01 * samplerate));   // 10 ms smoothing for Color and Grey\n\tfade_step = 1 / (0.02 * samplerate);         // On/Off: 20 ms linear fade\n\t// green: 2nd-order Butterworth highpass 200 Hz, then lowpass 1.5 kHz (TPT SVFs, Q 0.7071)\n\tq = tan(pi * 200 / samplerate);  gn_hg = q;  gn_hk = 1.41421 + q;  gn_hd = 1 / (1 + 1.41421 * q + q * q);\n\tq = tan(pi * 1500 / samplerate); gn_lg = q;  gn_lk = 1.41421 + q;  gn_ld = 1 / (1 + 1.41421 * q + q * q);\n\t// blue/violet: 2nd-order lowpass at 20 kHz (capped at 0.45 x samplerate). WHY: at 96 kHz most of\n\t// their energy sits above hearing and would push peaks over 1.\n\tq = tan(pi * min(20000, samplerate * 0.45) / samplerate);  bv_g = q;  bv_k = 1.41421 + q;  bv_d = 1 / (1 + 1.41421 * q + q * q);\n\n\t// grey 1: bass boost = two shelves rising below 215.4 and 1475.8 Hz (A-weighting corners x 2), pole 20 Hz\n\tp = tan(pi * 20 / samplerate);  gy_g = p / (1 + p);\n\tgy_k1 = p / tan(pi * 215.4 / samplerate);\n\tgy_k2 = p / tan(pi * 1475.8 / samplerate);\n\t// grey 2: very steep low cut, 8th-order Butterworth highpass at 160 Hz (four TPT SVFs).\n\t// WHY so steep: VCV cuts everything under 160 Hz like a wall.\n\tq = tan(pi * 160 / samplerate);  gy_hg = q;\n\tgy_hk1 = 1 / 0.5098 + q;  gy_hd1 = 1 / (1 + q / 0.5098 + q * q);\n\tgy_hk2 = 1 / 0.6013 + q;  gy_hd2 = 1 / (1 + q / 0.6013 + q * q);\n\tgy_hk3 = 1 / 0.9000 + q;  gy_hd3 = 1 / (1 + q / 0.9000 + q * q);\n\tgy_hk4 = 1 / 2.5629 + q;  gy_hd4 = 1 / (1 + q / 2.5629 + q * q);\n\t// grey floor: the input through a 4th-order lowpass at 140 Hz, mixed in quietly (VCV's gray keeps a\n\t// flat floor about 13 dB under its peak below the cut, instead of going silent)\n\tq = tan(pi * 140 / samplerate);  gy_fg = q;\n\tgy_fk1 = 1 / 0.5412 + q;  gy_fd1 = 1 / (1 + q / 0.5412 + q * q);\n\tgy_fk2 = 1 / 1.3066 + q;  gy_fd2 = 1 / (1 + q / 1.3066 + q * q);\n\t// grey 3: top rise = two zeros at 24388 Hz (the A-weighting 12194 Hz corner x 2), as a 2-tap FIR.\n\t// A plain filter bends near Nyquist, so the zero is solved to hit the true curve at\n\t// 12 kHz at this samplerate: (1 + zz^2 - 2 zz cos w) = T (1 - zz)^2, keep the root inside 1.\n\tfref = min(12000, samplerate * 0.45);\n\tw = 2 * pi * fref / samplerate;\n\ttt = 1 + (fref / 24388) * (fref / 24388);\n\tqa = 1 - tt;  qb = 2 * tt - 2 * cos(w);\n\tqr = sqrt(max(qb * qb - 4 * qa * qa, 0));\n\tz = (-qb - qr) / (2 * qa);\n\tif (abs(z) >= 1) { z = (-qb + qr) / (2 * qa); }\n\tgy_zz = z;  gy_fn = 1 / ((1 - z) * (1 - z));\n\t// grey 4: 2nd-order lowpass at 25 kHz (capped below Nyquist) so the top rise stops above hearing\n\tq = tan(pi * min(25000, top) / samplerate);  gy_lg = q;  gy_ld = 1 / (1 + 1.41421 * q + q * q);\n\tsr_seen = samplerate;\n}\n\n// ---- On/Off: 20 ms linear fade; when fully off, everything below is skipped (no CPU) ----\nonv = on_smooth;\ntarget = in1 > 0.5;\nonv = onv + clamp(target - onv, -fade_step, fade_step);\nresult = 0;\n// locals assigned inside the On block must exist before it (GenExpr rule)\nsr_ = 0; a0 = 0; a1 = 0; a2 = 0; a3 = 0; a4 = 0; a5 = 0; a6 = 0; w1 = 0; w2 = 0; w3 = 0; w4 = 0; b1 = 0;\nr1 = 0; r2 = 0; f1 = 0; f2 = 0; f3 = 0; nha = 0; nhb = 0; nla = 0; nlb = 0; ba = 0; bb = 0; va = 0; vb = 0;\nga1 = 0; ga2 = 0; h1a = 0; h1b = 0; h2a = 0; h2b = 0; h3a = 0; h3b = 0; h4a = 0; h4b = 0; fa1 = 0; fb1 = 0;\nfa2 = 0; fb2 = 0; x1 = 0; x2 = 0; la = 0; lb = 0; c = 0; ga = 0; black_now = 0; white_now = 0; x = 0; v = 0;\nlp = 0; n0 = 0; n1 = 0; n2 = 0; n3 = 0; n4 = 0; n5 = 0; n6 = 0; pink_raw = 0; pink = 0; white = 0; black = 0;\nn_red = 0; red = 0; hp = 0; bp = 0; ngha = 0; lo = 0; nghb = 0; green = 0; ngla = 0; nglb = 0; violet = 0;\nblue = 0; nba = 0; nbb = 0; nva = 0; nvb = 0; w0 = 0; wt1 = 0; wt2 = 0; wt3 = 0; wt4 = 0; wt5 = 0; wt6 = 0;\ncolour_mix = 0; pair_dry = 0; pair_grey = 0; grey_makeup = 0; amount_fix = 0; y = 0; m1 = 0; m2 = 0;\nnh1a = 0; nh1b = 0; nh2a = 0; nh2b = 0; nh3a = 0; nh3b = 0; nh4a = 0; nh4b = 0; fir = 0; nla2 = 0; nlb2 = 0;\ngrey_top = 0; nfa1 = 0; nfb1 = 0; flr = 0; nfa2 = 0; nfb2 = 0; grey = 0; dry = 0; wet = 0; result = 0;\nif (onv > 0) {\n\t// read state into locals (house rule: read all History first, write last)\n\tsr_ = s_red;\n\ta0 = s0; a1 = s1; a2 = s2; a3 = s3; a4 = s4; a5 = s5; a6 = s6;\n\tw1 = wh1; w2 = wh2; w3 = wh3; w4 = wh4;\n\tb1 = bk1;\n\tr1 = pr1; r2 = pr2;\n\tf1 = pf1; f2 = pf2; f3 = pf3;\n\tnha = gn_ha; nhb = gn_hb; nla = gn_la; nlb = gn_lb;\n\tba = bl_a; bb = bl_b; va = vl_a; vb = vl_b;\n\tga1 = gy_a1; ga2 = gy_a2;\n\th1a = gy_h1a; h1b = gy_h1b; h2a = gy_h2a; h2b = gy_h2b;\n\th3a = gy_h3a; h3b = gy_h3b; h4a = gy_h4a; h4b = gy_h4b;\n\tfa1 = gy_f1a; fb1 = gy_f1b; fa2 = gy_f2a; fb2 = gy_f2b;\n\tx1 = gy_x1; x2 = gy_x2;\n\tla = gy_la; lb = gy_lb;\n\n\t// inputs: clamp, then smooth so moves never zipper\n\tc = smooth_a * color_smooth + (1 - smooth_a) * clamp(in2, 0, 6);\n\tga = smooth_a * grey_smooth + (1 - smooth_a) * clamp(in3, 0, 100) * 0.01;\n\n\tblack_now = noise();                                          // one uniform random, -1..1\n\twhite_now = (black_now + noise() + noise() + noise()) * 0.5;  // bell-shaped, same RMS as one uniform\n\n\t// pink: 7 shelving sections in a row. Each = lp + (x - lp) * k  (gain 1 at DC, k at the top)\n\tx = white_now;\n\tv = (x - a0) * g0; lp = v + a0; n0 = lp + v; x = lp + (x - lp) * k0;\n\tv = (x - a1) * g1; lp = v + a1; n1 = lp + v; x = lp + (x - lp) * k1;\n\tv = (x - a2) * g2; lp = v + a2; n2 = lp + v; x = lp + (x - lp) * k2;\n\tv = (x - a3) * g3; lp = v + a3; n3 = lp + v; x = lp + (x - lp) * k3;\n\tv = (x - a4) * g4; lp = v + a4; n4 = lp + v; x = lp + (x - lp) * k4;\n\tv = (x - a5) * g5; lp = v + a5; n5 = lp + v; x = lp + (x - lp) * k5;\n\tv = (x - a6) * g6; lp = v + a6; n6 = lp + v; x = lp + (x - lp) * k6;\n\tpink_raw = x;\n\t// pink top fix (3-tap, centred one sample back), so pink is one sample late...\n\tpink = (1 + 2 * pk_c) * r1 - pk_c * (pink_raw + r2);\n\t// ...and every other colour uses the white from one sample back, to stay in step with it.\n\t// (Out of step, blue + violet halfway between partly cancelled: -7.7 dB in the sim.)\n\twhite = w1;\n\tblack = b1;\n\n\t// red: TPT one-pole lowpass (20 Hz)\n\tv = (white - sr_) * g_red;  lp = v + sr_;  n_red = lp + v;\n\tred = lp;\n\n\t// green: highpass 200 Hz (take hp) then lowpass 1.5 kHz (take lo)\n\thp = (white - gn_hk * nha - nhb) * gn_hd; bp = gn_hg * hp + nha; ngha = gn_hg * hp + bp; lo = gn_hg * bp + nhb; nghb = gn_hg * bp + lo;\n\tgreen = hp;\n\thp = (green - gn_lk * nla - nlb) * gn_ld; bp = gn_lg * hp + nla; ngla = gn_lg * hp + bp; lo = gn_lg * bp + nlb; nglb = gn_lg * bp + lo;\n\tgreen = lo;\n\n\t// violet = difference of white (+6 dB/oct); blue = difference of pink (-3 + 6 = +3 dB/oct).\n\t// Each difference is a 4-tap FIR: the plain difference x - x1 plus a 1/24 top fix (a plain\n\t// difference loses 1.6 dB at 16 kHz at 48 kHz): -c x + (1 + 3c) x1 - (1 + 3c) x2 + c x3, c = 1/24\n\tviolet = (-0.0416667 * white + 1.125 * w2 - 1.125 * w3 + 0.0416667 * w4) * diff_gain;\n\tblue = (-0.0416667 * pink + 1.125 * f1 - 1.125 * f2 + 0.0416667 * f3) * diff_gain;\n\t// ... then the 20 kHz lowpass on each\n\thp = (blue - bv_k * ba - bb) * bv_d; bp = bv_g * hp + ba; nba = bv_g * hp + bp; lo = bv_g * bp + bb; nbb = bv_g * bp + lo; blue = lo;\n\thp = (violet - bv_k * va - vb) * bv_d; bp = bv_g * hp + va; nva = bv_g * hp + bp; lo = bv_g * bp + vb; nvb = bv_g * bp + lo; violet = lo;\n\n\t// blend weights: triangle around each colour's number (only the two neighbours are non-zero)\n\tw0 = max(0, 1 - abs(c));\n\twt1 = max(0, 1 - abs(c - 1));\n\twt2 = max(0, 1 - abs(c - 2));\n\twt3 = max(0, 1 - abs(c - 3));\n\twt4 = max(0, 1 - abs(c - 4));\n\twt5 = max(0, 1 - abs(c - 5));\n\twt6 = max(0, 1 - abs(c - 6));\n\n\t// per-colour gains = equal audible RMS (measured in the Python sim at 48 kHz)\n\tcolour_mix = red * 6.754 * w0\n\t\t+ pink * 3.6604 * wt1\n\t\t+ green * 0.7156 * wt2\n\t\t+ white * 0.1898 * wt3\n\t\t+ black * 0.1898 * wt4\n\t\t+ blue * 0.7506 * wt5\n\t\t+ violet * 0.01856 * wt6;\n\t// WHY the pair fix: two neighbours that are not fully in step (black vs white, green vs white...)\n\t// add up quieter than either alone halfway between. w_a * w_b is 0.25 halfway, 0 at whole numbers.\n\tpair_dry = 1 + 0.336 * w0 * wt1 + 0.986 * wt1 * wt2 + 1.574 * wt2 * wt3 + 0.629 * wt3 * wt4 + 1.832 * wt4 * wt5 + 0.275 * wt5 * wt6;\n\tpair_grey = 1 + 0.21 * w0 * wt1 + 1.983 * wt1 * wt2 + 0.281 * wt2 * wt3 + 0.623 * wt3 * wt4 + 1.708 * wt4 * wt5 + 0.27 * wt5 * wt6;\n\t// grey make-up per colour: the curve boosts lows ~15 dB, so each colour needs its own gain back\n\tgrey_makeup = 230.7 * w0 + 218.5 * wt1 + 246.8 * wt2 + 498.2 * wt3 + 496.0 * wt4 + 620.3 * wt5 + 604.5 * wt6;\n\t// half-way grey amounts dip a little (dry and grey partly cancel); bump back, mostly for red/pink\n\tamount_fix = 1 + (0.933 * w0 + 1.051 * wt1 + 0.533 * wt2 + 0.236 * wt3 + 0.235 * wt4 + 0.015 * wt5 + 0.005 * wt6) * ga * (1 - ga);\n\n\t// grey FILTER on the colour mix: bass shelves -> 160 Hz low cut -> top-rise FIR -> 25 kHz lowpass, plus the low floor\n\ty = colour_mix;\n\tv = (y - ga1) * gy_g; lp = v + ga1; m1 = lp + v; y = lp + (y - lp) * gy_k1;\n\tv = (y - ga2) * gy_g; lp = v + ga2; m2 = lp + v; y = lp + (y - lp) * gy_k2;\n\thp = (y - gy_hk1 * h1a - h1b) * gy_hd1; bp = gy_hg * hp + h1a; nh1a = gy_hg * hp + bp; lo = gy_hg * bp + h1b; nh1b = gy_hg * bp + lo; y = hp;\n\thp = (y - gy_hk2 * h2a - h2b) * gy_hd2; bp = gy_hg * hp + h2a; nh2a = gy_hg * hp + bp; lo = gy_hg * bp + h2b; nh2b = gy_hg * bp + lo; y = hp;\n\thp = (y - gy_hk3 * h3a - h3b) * gy_hd3; bp = gy_hg * hp + h3a; nh3a = gy_hg * hp + bp; lo = gy_hg * bp + h3b; nh3b = gy_hg * bp + lo; y = hp;\n\thp = (y - gy_hk4 * h4a - h4b) * gy_hd4; bp = gy_hg * hp + h4a; nh4a = gy_hg * hp + bp; lo = gy_hg * bp + h4b; nh4b = gy_hg * bp + lo; y = hp;\n\tfir = (y - 2 * gy_zz * x1 + gy_zz * gy_zz * x2) * gy_fn;\n\thp = (fir - (1.41421 + gy_lg) * la - lb) * gy_ld; bp = gy_lg * hp + la; nla2 = gy_lg * hp + bp; lo = gy_lg * bp + lb; nlb2 = gy_lg * bp + lo;\n\tgrey_top = lo;\n\thp = (colour_mix - gy_fk1 * fa1 - fb1) * gy_fd1; bp = gy_fg * hp + fa1; nfa1 = gy_fg * hp + bp; lo = gy_fg * bp + fb1; nfb1 = gy_fg * bp + lo; flr = lo;\n\thp = (flr - gy_fk2 * fa2 - fb2) * gy_fd2; bp = gy_fg * hp + fa2; nfa2 = gy_fg * hp + bp; lo = gy_fg * bp + fb2; nfb2 = gy_fg * bp + lo; flr = lo;\n\tgrey = grey_top + flr * 0.0023;   // floor level measured in the sim to match a VCV recording\n\n\tdry = colour_mix * pair_dry;\n\twet = grey * grey_makeup * pair_grey;\n\tresult = (dry + (wet - dry) * ga) * amount_fix * level * onv;\n\n\t// write state last\n\ts_red = n_red;\n\ts0 = n0; s1 = n1; s2 = n2; s3 = n3; s4 = n4; s5 = n5; s6 = n6;\n\twh4 = w3; wh3 = w2; wh2 = w1; wh1 = white_now;\n\tbk1 = black_now;\n\tpr2 = r1; pr1 = pink_raw;\n\tpf3 = f2; pf2 = f1; pf1 = pink;\n\tgn_ha = ngha; gn_hb = nghb; gn_la = ngla; gn_lb = nglb;\n\tbl_a = nba; bl_b = nbb; vl_a = nva; vl_b = nvb;\n\tgy_a1 = m1; gy_a2 = m2;\n\tgy_h1a = nh1a; gy_h1b = nh1b; gy_h2a = nh2a; gy_h2b = nh2b;\n\tgy_h3a = nh3a; gy_h3b = nh3b; gy_h4a = nh4a; gy_h4b = nh4b;\n\tgy_f1a = nfa1; gy_f1b = nfb1; gy_f2a = nfa2; gy_f2b = nfb2;\n\tgy_x2 = x1; gy_x1 = y;\n\tgy_la = nla2; gy_lb = nlb2;\n\tcolor_smooth = c;\n\tgrey_smooth = ga;\n}\non_smooth = onv;\nout1 = clamp(result, -1, 1);   // safety only: peaks stay under 0.6 at every samplerate\n",
                                                    "fontface": 0,
                                                    "fontname": "<Monospaced>",
                                                    "fontsize": 12.0,
                                                    "id": "obj-code",
                                                    "maxclass": "codebox",
                                                    "numinlets": 3,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        20.0,
                                                        94.0,
                                                        1060.0,
                                                        600.0
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "id": "obj-out1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "outlettype": [],
                                                    "patching_rect": [
                                                        20.0,
                                                        724.0,
                                                        140.0,
                                                        22.0
                                                    ],
                                                    "text": "out 1 @comment Noise"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "source": [
                                                        "obj-in1",
                                                        0
                                                    ],
                                                    "destination": [
                                                        "obj-code",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [
                                                        "obj-in2",
                                                        0
                                                    ],
                                                    "destination": [
                                                        "obj-code",
                                                        1
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [
                                                        "obj-in3",
                                                        0
                                                    ],
                                                    "destination": [
                                                        "obj-code",
                                                        2
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [
                                                        "obj-code",
                                                        0
                                                    ],
                                                    "destination": [
                                                        "obj-out1",
                                                        0
                                                    ]
                                                }
                                            }
                                        ]
                                    }
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-sout1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        30.0,
                                        250.0,
                                        240.0,
                                        23.0
                                    ],
                                    "rnbo_classname": "out~",
                                    "rnbo_extra_attributes": {
                                        "meta": "",
                                        "comment": ""
                                    },
                                    "rnbo_serial": 1,
                                    "rnbo_uniqueid": "out~_obj-sout1",
                                    "text": "out~ 1 @comment \"Noise (Signal) mono; about -20 dBFS RMS for every colour\""
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Lato",
                                    "fontsize": 12.0,
                                    "id": "obj-note",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "linecount": 3,
                                    "patching_rect": [
                                        30.0,
                                        300.0,
                                        640.0,
                                        50.0
                                    ],
                                    "text": "gen~ code MUST MATCH br.noise.1.0 (same gen~ patcher and codebox). The three params are the plugin parameters and also set by inlets 1-3, so the external has the same inlets as the plain abstraction. No State output in RNBO."
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "source": [
                                        "obj-ein1",
                                        0
                                    ],
                                    "destination": [
                                        "pOn",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "pOn",
                                        0
                                    ],
                                    "destination": [
                                        "obj-gen",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "obj-ein2",
                                        0
                                    ],
                                    "destination": [
                                        "pColor",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "pColor",
                                        0
                                    ],
                                    "destination": [
                                        "obj-gen",
                                        1
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "obj-ein3",
                                        0
                                    ],
                                    "destination": [
                                        "pGrey",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "pGrey",
                                        0
                                    ],
                                    "destination": [
                                        "obj-gen",
                                        2
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "obj-gen",
                                        0
                                    ],
                                    "destination": [
                                        "obj-sout1",
                                        0
                                    ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [
                        38.0,
                        330.0,
                        200.0,
                        22.0
                    ],
                    "rnboversion": "1.4.3",
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_invisible": 1,
                            "parameter_longname": "rnbo~",
                            "parameter_modmode": 0,
                            "parameter_shortname": "rnbo~",
                            "parameter_type": 3
                        }
                    },
                    "saved_object_attributes": {
                        "optimization": "O1",
                        "parameter_enable": 1,
                        "uuid": "91f099b6-a780-4fbb-ba02-5c870cb24735"
                    },
                    "text": "rnbo~",
                    "varname": "rnbo~"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-export",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "linecount": 3,
                    "patching_rect": [
                        260.0,
                        330.0,
                        340.0,
                        47.0
                    ],
                    "text": "EXPORT NAME: br.noise.1.0~\nMax External Export asks for a name: keep the ~ at the end."
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-hint",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "linecount": 3,
                    "patching_rect": [
                        260.0,
                        140.0,
                        340.0,
                        62.0
                    ],
                    "text": "Set On, Color (0 red, 1 pink, 2 green, 3 white, 4 black, 5 blue, 6 violet) and Grey with the attrui controls. The gain starts at -70 dB: turn on the audio, then raise it slowly."
                }
            },
            {
                "box": {
                    "id": "obj-5",
                    "lastchannelcount": 0,
                    "maxclass": "live.gain~",
                    "numinlets": 2,
                    "numoutlets": 5,
                    "outlettype": [
                        "signal",
                        "signal",
                        "",
                        "float",
                        "list"
                    ],
                    "parameter_enable": 1,
                    "patching_rect": [
                        38.0,
                        380.0,
                        48.0,
                        136.0
                    ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [
                                -70.0
                            ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "Out",
                            "parameter_mmax": 6.0,
                            "parameter_mmin": -70.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Out",
                            "parameter_type": 0,
                            "parameter_unitstyle": 4
                        }
                    },
                    "varname": "live.gain~"
                }
            },
            {
                "box": {
                    "id": "obj-6",
                    "maxclass": "ezdac~",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patching_rect": [
                        38.0,
                        530.0,
                        45.0,
                        45.0
                    ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-attr0",
                    "maxclass": "attrui",
                    "attr": "On",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        38.0,
                        140.0,
                        180.0,
                        22.0
                    ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-attr1",
                    "maxclass": "attrui",
                    "attr": "Color",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        38.0,
                        164.0,
                        180.0,
                        22.0
                    ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-attr2",
                    "maxclass": "attrui",
                    "attr": "Grey",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        38.0,
                        188.0,
                        180.0,
                        22.0
                    ]
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "source": [
                        "obj-7",
                        0
                    ],
                    "destination": [
                        "obj-5",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-7",
                        0
                    ],
                    "destination": [
                        "obj-5",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-5",
                        0
                    ],
                    "destination": [
                        "obj-6",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-5",
                        1
                    ],
                    "destination": [
                        "obj-6",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-attr0",
                        0
                    ],
                    "destination": [
                        "obj-7",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-attr1",
                        0
                    ],
                    "destination": [
                        "obj-7",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-attr2",
                        0
                    ],
                    "destination": [
                        "obj-7",
                        0
                    ]
                }
            }
        ]
    }
}