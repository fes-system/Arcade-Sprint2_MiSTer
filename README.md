**This is the [FES](https://github.com/fes-system/fes) version, for the DE25-Nano.** It builds the arcade game Sprint 2 as `mister.sprint2`, from [MiSTer-devel/Arcade-Sprint2_MiSTer](https://github.com/MiSTer-devel/Arcade-Sprint2_MiSTer). The work is on the `fes` branch.

What FES changed:

- All game logic runs on one 12 MHz clock with enables, in place of upstream's divided clocks.
- The steering encoder keeps its position between clock edges.
- The coin has its own pad button, Y (top). Upstream shares it with Next Track.
- The Cyclone V memories are replaced by block RAM that the DE25 has.
- High scores are not saved. The game ROMs are not in this repository: you supply your own MAME set.

Every change, with its reason, is in [fes/README.md](fes/README.md). Games tested on FES are listed at [fes-system.org](https://fes-system.org/cores/).

The rest of this page is upstream's and describes the MiSTer build. Its installation steps and some of its features don't apply to FES.

---

# Sprint2

FPGA implementation by james10952001 of [Sprint Two](https://github.com/james10952001/Sprint2 "Sprint Two") arcade game released by Kee Games in 1976


Port to MiSTer by Alan Steremberg

The original Sprint game had a steering wheel with a quadrature encoder. This version implements a converter from the digital joystick inputs.

In this version the gear number is displayed below the track. This is because on MiSTer there is no physical gearshifter control.

# Keyboard inputs :
```
   F1          : Coin + Start 1P
   F2          : Coin + Start 2P
   LEFT,RIGHT arrows : Steering
   

 Joystick support. (Converts the digital joystick to a simulated quadrature encoding)
```
 
# ROMs
```
                                *** Attention ***

ROMs are not included. In order to use this arcade, you need to provide the
correct ROMs.

To simplify the process .mra files are provided in the releases folder, that
specifies the required ROMs with checksums. The ROMs .zip filename refers to the
corresponding file of the M.A.M.E. project.

Please refer to https://github.com/MiSTer-devel/Main_MiSTer/wiki/Arcade-Roms for
information on how to setup and use the environment.

Quickreference for folders and file placement:

/_Arcade/<game name>.mra
/_Arcade/cores/<game rbf>.rbf
/_Arcade/mame/<mame rom>.zip
/_Arcade/hbmame/<hbmame rom>.zip

```
