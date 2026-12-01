# Bandgap Reference (BGR) in SkyWater Sky130

A 1.2 V bandgap voltage reference with an enable input, designed in the open source **Sky130** process. The project covers schematic, simulation, layout, post-layout simulation, DRC and LVS.

- **Output:** ~1.2 V reference voltage at a supply of 3.3 V , with an enable input
- **Temperature range:** -40 °C to 140 °C
- **DRC:** 0 errors
- **LVS:** clean

**Tools:** Xschem, ngspice, Magic, netgen, Sky130A PDK

---

## Contents

1. [Circuit](#1-circuit)
2. [Working Principle](#2-working-principle)
3. [Schematic Simulation](#3-schematic-simulation)
4. [Layout](#4-layout)
5. [Post-Layout Simulation](#5-post-layout-simulation)
6. [LVS](#6-lvs)
7. [Note on File Changes](#7-note-on-file-changes)

---

## 1. Circuit

A Bandgap Reference (BGR) is an analog circuit designed to generate a stable reference voltage that is relatively insensitive to temperature variations and supply voltage fluctuations. It combines voltage components with opposing temperature coefficients to achieve temperature compensation.

Bandgap reference circuits are widely used in integrated circuits as reliable voltage references for biasing and analog signal processing, serving as fundamental building blocks in power management, data converters and other mixed-signal systems.

![Reference architecture](Images/BGR_generic.png)

Implemented in Xschem with Sky130 devices: [BGR_sky130.sch](Files/BGR_sky130.sch)

![Xschem schematic](Images/BGR_sch_sky130.png)

| Block | Device | Size |
|---|---|---|
| PMOS mirror (M1, M3, M9) | `pfet_g5v0d10v5` | 20 / 5 |
| NMOS cascode / enable (M2, M4–M8, M10) | `nfet_g5v0d10v5` | 20 / 5 |
| Start-up device (M11) | `nfet_g5v0d10v5` | 20 / 1 |
| Bipolar Q1 / Q2 / Q3 | `pnp_05v5_W3p40L3p40` | 1x / 8x / 1x |
| R1 / R2 / R3 | `res_xhigh_po_0p35` | 24 kΩ / 216 kΩ / 100 kΩ (start-up) |

The `En` pin gates the cascode devices to switch the reference on and off.

---

## 2. Working Principle

The Bandgap Reference (BGR) circuit combines the Proportional-to-Absolute-Temperature (PTAT) and Complementary-to-Absolute-Temperature (CTAT) voltage components to generate a temperature-compensated reference voltage.

The PTAT component increases with temperature, while the CTAT component decreases with temperature. By appropriately scaling and combining these components, their temperature dependencies can be compensated to obtain a relatively temperature-independent reference voltage.

The design uses MOS devices and parasitic bipolar transistors along with resistors to generate and combine these voltage components.

![Formula](Images/Formula.png) 


---

## 3. Schematic Simulation

The BGR schematic was simulated using ngspice to evaluate its behaviour under varying operating conditions. Temperature sweep analysis was performed to observe the reference voltage variation across different temperatures, while supply voltage sweep analysis was carried out to examine the circuit's response to changes in supply voltage.

These simulations were used to assess the circuit's temperature compensation behaviour and reference voltage stability against supply variations.

![Vref, CTAT and PTAT together](Images/BGR_op.png)


Temperature sweep from -40 °C to 140 °C at VDD = 3.3 V (typical corner).

| CTAT: V(F) | PTAT: V(Vref,F) |
|:---:|:---:|
| ![CTAT](Images/ctat_curve_sch.png) | ![PTAT](Images/ptat_curve_sch.png) |

**Vref over temperature**

![Vref bell curve (schematic)](Images/bell_curve_sch.png)

**Supply sweep (2 V to 4 V)**

| Vref vs VDD | Branch currents vs VDD |
|:---:|:---:|
| ![Vref vs supply](Images/Vref_supply_sweep.png) | ![Currents vs supply](Images/current_supply_sweep.png) |

Files: [BGR_temp.spice](Files/BGR_temp.spice) | [BGR_supply.spice](Files/BGR_supply.spice)  


---

## 4. Layout 

The physical layout of the BGR circuit was implemented using Magic VLSI with the Sky130 PDK. The layout includes the placement and interconnection of MOS transistors, resistors and parasitic bipolar devices, following the circuit schematic.

The layout was subsequently extracted to generate a SPICE netlist for LVS verification against the original schematic.
Drawn in Magic with Sky130 devices.  

Layout: [BGR_layout.mag](Layout/BGR_layout.mag) 

![Full layout](Images/layout_full.png)

![Layout (zoomed)](Images/BGR_layout.png)

**DRC: 0 errors**

![DRC](Images/DRC.png)

---

## 5. Post Layout Simulation

Post-layout simulations were performed using the extracted SPICE netlist generated from the physical layout. The extraction incorporates parasitic capacitances associated with the layout, allowing the circuit to be evaluated with layout-dependent effects included.

The extracted netlist was simulated using ngspice to examine the circuit behaviour after layout implementation and account for the parasitic effects introduced during layout design.

![op](Images/layout_op.png) 


| CTAT: V(F) | PTAT: V(Vref,F) |
|:---:|:---:|
| ![CTAT](Images/ctat_layout.png) | ![PTAT](Images/ptat_layout.png) |

**Vref over temperature**

![Vref bell curve (layout)](Images/bell_curve_layout.png)

The post-layout curve has the same bell shape and level as the schematic simulation.

Netlist: [BGR_layout.spice](Layout/BGR_layout.spice)

---

## 6. LVS

LVS (Layout Versus Schematic) verification was performed to validate the physical layout against the original circuit schematic. The extracted layout netlist was compared with the schematic netlist to verify device correspondence, connectivity and terminal matching.

Necessary modifications were made during the verification process to resolve port recognition and netlist compatibility issues. The final LVS comparison was successful, confirming that the layout corresponds to the intended circuit design.

Checked with netgen. The layout and schematic match uniquely: 17 devices, 15 nets, pins equivalent.

![LVS result](Images/LVS.png)

Files: [layout netlist](Files/BGR_layout_LVS.spice) | [schematic netlist](Files/BGR_sky130_lvs.spice) | [netgen output](Files/BGR_lvs.out)


---

## 7. Note on File Changes

> [!NOTE]
> Some necessary edits were made to the generated netlists so that simulation and LVS run correctly. **They only fix units and formatting. They do not change the circuit.**

- **Resistor lengths × 0.005.** Magic writes lengths in layout units (1 unit = 0.005 µm). `.option scale=0.005u` converts the transistor sizes, but ngspice does not apply it to the length of the Sky130 resistors. So the three resistor lengths were multiplied by 0.005 by hand (to µm). Without this the resistors were about 200× too large and Vref came out in the mV range instead of 1.2 V. After the fix they match the schematic values (24 kΩ, 100 kΩ, 216 kΩ).
- **`**FLOATING` tags removed** from the extracted capacitors. They have no electrical meaning and ngspice cannot parse them. The capacitors themselves were kept.
- **Testbench added** (supplies, enable, load, temperature sweep), since the extracted netlist has none.

**LVS netlists** 

- Separate clean copies, so the simulation files keep their original values.
- Test-only parts (supplies, load resistor, 0 V probe sources) removed.
- Ideal resistors replaced with Sky130 resistor devices to match the layout; ground renamed `0` → `gnd`.


---

### Resource

This project was built while following the [VSD Intern - Analog Bandgap Reference design using Sky130](https://www.udemy.com/share/104t0S3@aFnuPlIr4CZcLLj8bT8myCrIiYNnzkMrMTbzpzmTeB9fkgioKuRxS4ZM9uLuzO77Lw==/) course on Udemy by **VSD (VLSI System Design)**.  

The reference architecture and the working principle follow that course. 

![u](Images/Certificate.jpg)
