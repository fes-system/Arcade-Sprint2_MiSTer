# Sprint 2 on the FES DE25

This experimental MiSTer port uses the FES DE25 shell.
The `master` branch mirrors [upstream](https://github.com/MiSTer-devel/Arcade-Sprint2_MiSTer).
Port changes live on `fes`.

Launch with the game's MRA and your own matching MAME set.
High scores are not saved.

## Changes from upstream

- The top uses `sys/emu_ports.vh` from the shell, declares nets before
  use in Quartus Pro and accepts downloads without wait states.
- The project uses VHDL-2008 for component binding and port maps.
- The steering encoder keeps its counter between clock edges.
- Inferred RAM replaces the Cyclone V memories, including the 1 KiB
  CPU and playfield RAM. The T65 address bus is connected at full width.
  Only connected PROM bits are stored.
- VHDL instantiates the RAM entities explicitly and handles unknown
  values in the input and sound decoders.
- The game logic uses the existing 12 MHz PLL output. Counter and CPU
  phases enable updates to video, RAM, the CPU and sound. Steering samples
  the encoder on the falling edge after each rising-edge update.
- The car shift registers sample the PROM synchronously and preserve the
  previous load select through the byte change at the decoder boundary.
- The coin is on Y (top). Upstream puts it on X with Next Track, which
  leaves it without a pad button here.
