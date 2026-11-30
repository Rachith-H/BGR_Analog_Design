v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -2960 -1420 -2960 -1360 {lab=vdd}
N -2960 -1420 -2190 -1420 {lab=vdd}
N -2190 -1420 -2190 -1360 {lab=vdd}
N -2440 -1420 -2440 -1360 {lab=vdd}
N -2600 -1420 -2600 -1360 {lab=vdd}
N -2640 -1330 -2600 -1330 {lab=vdd}
N -2440 -1330 -2390 -1330 {lab=vdd}
N -2190 -1330 -2150 -1330 {lab=vdd}
N -2600 -1300 -2600 -1230 {lab=A}
N -2440 -1300 -2440 -1230 {lab=C}
N -2440 -1200 -2390 -1200 {lab=0}
N -2640 -1200 -2600 -1200 {lab=0}
N -2600 -1170 -2600 -1110 {lab=B}
N -2440 -1170 -2440 -1110 {lab=D}
N -2440 -1050 -2440 -1000 {lab=Vy}
N -2440 -940 -2440 -900 {lab=J}
N -2600 -1050 -2600 -930 {lab=Vx}
N -2600 -870 -2600 -740 {lab=I}
N -2440 -840 -2440 -740 {lab=E}
N -2190 -1300 -2190 -1230 {lab=H}
N -2190 -1200 -2150 -1200 {lab=0}
N -2190 -1170 -2190 -1070 {lab=Vz}
N -2190 -1010 -2190 -940 {lab=Vref}
N -2190 -880 -2190 -750 {lab=F}
N -2960 -1300 -2960 -1240 {lab=Vw}
N -2960 -1180 -2960 -1110 {lab=K}
N -2960 -1080 -2930 -1080 {lab=0}
N -2790 -1000 -2750 -1000 {lab=0}
N -2960 -1050 -2960 -830 {lab=G}
N -2960 -770 -2960 -640 {lab=0}
N -2960 -640 -2190 -640 {lab=0}
N -2190 -690 -2190 -640 {lab=0}
N -2440 -680 -2440 -640 {lab=0}
N -2600 -680 -2600 -640 {lab=0}
N -2660 -710 -2640 -710 {lab=0}
N -2660 -710 -2660 -640 {lab=0}
N -2500 -710 -2480 -710 {lab=0}
N -2500 -710 -2500 -640 {lab=0}
N -2270 -720 -2230 -720 {lab=0}
N -2270 -720 -2270 -640 {lab=0}
N -2560 -1330 -2480 -1330 {lab=C}
N -2560 -1200 -2480 -1200 {lab=A}
N -2550 -1240 -2550 -1200 {lab=A}
N -2600 -1240 -2550 -1240 {lab=A}
N -2500 -1330 -2500 -1280 {lab=C}
N -2500 -1280 -2440 -1280 {lab=C}
N -2290 -1330 -2230 -1330 {lab=C}
N -2600 -1080 -2570 -1080 {lab=0}
N -2440 -1080 -2400 -1080 {lab=0}
N -2960 -1000 -2830 -1000 {lab=G}
N -2790 -1270 -2790 -1030 {lab=C}
N -2790 -1270 -2540 -1270 {lab=C}
N -2540 -1330 -2540 -1270 {lab=C}
N -2790 -970 -2790 -640 {lab=0}
N -2920 -800 -2870 -800 {lab=A}
N -2870 -910 -2870 -800 {lab=A}
N -2870 -910 -2700 -910 {lab=A}
N -2700 -970 -2700 -910 {lab=A}
N -2700 -970 -2530 -970 {lab=A}
N -2530 -1200 -2530 -970 {lab=A}
N -2190 -980 -1940 -980 {lab=Vref}
N -2060 -980 -2060 -890 {lab=Vref}
N -2190 -640 -2060 -640 {lab=0}
N -2060 -830 -2060 -640 {lab=0}
N -3020 -800 -2960 -800 {lab=0}
N -2440 -1260 -2290 -1260 {lab=C}
N -2290 -1330 -2290 -1260 {lab=C}
N -3030 -1080 -3000 -1080 {lab=En}
N -2660 -1080 -2640 -1080 {lab=En}
N -2490 -1080 -2480 -1080 {lab=En}
N -2250 -1200 -2230 -1200 {lab=En}
N -3170 -1060 -3170 -980 {lab=En}
N -3250 -1040 -3250 -990 {lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} -2580 -1330 0 1 {name=M9
L=5
W=20
nf=1 mult=1
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -2580 -1200 0 1 {name=M5
L=5
W=20
nf=1 mult=1
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} -2460 -1330 0 0 {name=M1
L=5
W=20
nf=1 mult=1
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -2460 -1200 0 0 {name=M2
L=5
W=20
nf=1 mult=1
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} -2210 -1330 0 0 {name=M3
L=5
W=20
nf=1 mult=1
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -2210 -1200 0 0 {name=M4
L=5
W=20
nf=1 mult=1
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -2620 -1080 0 0 {name=M6
L=5
W=20
nf=1 mult=1
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -2460 -1080 0 0 {name=M7
L=5
W=20
nf=1 mult=1
model=nfet_g5v0d10v5
spiceprefix=X
}
C {res.sym} -2440 -870 0 0 {name=R1
value=24K
footprint=1206
device=resistor
m=1}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -2980 -1080 0 0 {name=M8
L=5
W=20
nf=1 mult=1
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -2810 -1000 0 0 {name=M10
L=5
W=20
nf=1 mult=1
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -2940 -800 0 1 {name=M11
L=1
W=20
nf=1 mult=1
model=nfet_g5v0d10v5
spiceprefix=X
}
C {vsource.sym} -2960 -1210 0 0 {name=V1 value=0 savecurrent=false}
C {vsource.sym} -2600 -900 0 0 {name=V2 value=0 savecurrent=false}
C {vsource.sym} -2440 -970 0 0 {name=V3 value=0 savecurrent=false}
C {res.sym} -2190 -910 0 0 {name=R2
value=216K
footprint=1206
device=resistor
m=1}
C {vsource.sym} -2190 -1040 0 0 {name=V4 value=0 savecurrent=false}
C {res.sym} -2960 -1330 0 0 {name=R3
value=100K
footprint=1206
device=resistor
m=1}
C {res.sym} -2060 -860 0 0 {name=Rl
value=100000000
footprint=1206
device=resistor
m=1}
C {lab_pin.sym} -1940 -980 2 0 {name=p1 sig_type=std_logic lab=Vref}
C {lab_pin.sym} -2380 -1420 1 0 {name=p2 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -2390 -1330 2 0 {name=p3 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -2640 -1330 0 0 {name=p4 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -2150 -1330 2 0 {name=p5 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -2500 -1200 1 0 {name=p15 sig_type=std_logic lab=A}
C {lab_pin.sym} -2600 -1140 0 0 {name=p16 sig_type=std_logic lab=B}
C {lab_pin.sym} -2520 -1330 1 0 {name=p17 sig_type=std_logic lab=C}
C {lab_pin.sym} -2440 -1140 0 0 {name=p18 sig_type=std_logic lab=D}
C {lab_pin.sym} -2440 -790 0 0 {name=p19 sig_type=std_logic lab=E}
C {lab_pin.sym} -2190 -810 0 0 {name=p20 sig_type=std_logic lab=F}
C {lab_pin.sym} -2960 -980 0 0 {name=p21 sig_type=std_logic lab=G}
C {lab_pin.sym} -2190 -1260 0 0 {name=p22 sig_type=std_logic lab=H}
C {lab_pin.sym} -2600 -800 0 0 {name=p23 sig_type=std_logic lab=I}
C {lab_pin.sym} -2440 -920 0 0 {name=p24 sig_type=std_logic lab=J}
C {lab_pin.sym} -2960 -1160 0 0 {name=p25 sig_type=std_logic lab=K}
C {lab_pin.sym} -2600 -950 0 0 {name=p26 sig_type=std_logic lab=Vx}
C {lab_pin.sym} -2440 -1030 0 0 {name=p27 sig_type=std_logic lab=Vy}
C {lab_pin.sym} -2190 -1120 0 0 {name=p28 sig_type=std_logic lab=Vz}
C {lab_pin.sym} -2960 -1270 0 0 {name=p29 sig_type=std_logic lab=Vw}
C {lab_pin.sym} -3030 -1080 0 0 {name=p30 sig_type=std_logic lab=En}
C {lab_pin.sym} -2660 -1080 0 0 {name=p31 sig_type=std_logic lab=En}
C {lab_pin.sym} -2490 -1080 0 0 {name=p32 sig_type=std_logic lab=En}
C {lab_pin.sym} -2250 -1200 0 0 {name=p33 sig_type=std_logic lab=En}
C {vsource.sym} -3170 -950 0 0 {name=V5 value=3.3 savecurrent=false}
C {gnd.sym} -3170 -920 0 0 {name=l1 lab=0}
C {lab_pin.sym} -3170 -1050 0 0 {name=p34 sig_type=std_logic lab=En}
C {lab_pin.sym} -3250 -1040 0 0 {name=p35 sig_type=std_logic lab=vdd}
C {vsource.sym} -3250 -960 0 0 {name=V6 value=3.3 savecurrent=false}
C {gnd.sym} -3250 -930 0 0 {name=l2 lab=0}
C {devices/code.sym} -3290 -1220 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt

.dc temp -40 140 0.1
.control
run
plot v(F) v(vref,F) v(vref)
plot v(Vref)
plot v(F)
plot v(Vref,F)
.endc


"
spice_ignore=false}
C {gnd.sym} -2540 -640 0 0 {name=l4 lab=0}
C {gnd.sym} -3020 -800 0 0 {name=l3 lab=0}
C {gnd.sym} -2750 -1000 0 0 {name=l5 lab=0}
C {gnd.sym} -2570 -1080 0 0 {name=l6 lab=0}
C {gnd.sym} -2400 -1080 0 0 {name=l7 lab=0}
C {gnd.sym} -2390 -1200 0 0 {name=l8 lab=0}
C {gnd.sym} -2640 -1200 0 0 {name=l9 lab=0}
C {gnd.sym} -2150 -1200 0 0 {name=l10 lab=0}
C {gnd.sym} -2930 -1080 0 0 {name=l11 lab=0}
C {sky130_fd_pr/pnp_05v5.sym} -2620 -710 0 0 {name=Q1
model=pnp_05v5_W3p40L3p40
m=1
spiceprefix=X
}
C {sky130_fd_pr/pnp_05v5.sym} -2460 -710 0 0 {name=Q2
model=pnp_05v5_W3p40L3p40
m=8
spiceprefix=X
}
C {sky130_fd_pr/pnp_05v5.sym} -2210 -720 0 0 {name=Q3
model=pnp_05v5_W3p40L3p40
m=1
spiceprefix=X
}
