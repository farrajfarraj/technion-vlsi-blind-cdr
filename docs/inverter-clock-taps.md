# Inverter clock taps

## Run with your partner

1. Open PowerShell at the repository root and run this once to prepare the reference model. If you already have the model from the shared LTspice ZIP, you can copy its 16nm_HP.pm beside the schematics. [Model provenance](../models/README.md)

   ~~~powershell
   .\simulations\inverter-taps\prepare-model.ps1
   ~~~

2. Open **Inverter15.asc** in LTspice and click **Run**. Plot V(clk), V(clk2), V(clk15), V(out1), V(out2), and V(out15). These are the labels on the partner’s sheet. At 0.35 V, the first and last clock edges are about 25.05 ps and 119.88 ps. Q1 crosses after its next local clock and the other 14 Q outputs settle during their first cycle. The **Inverter10.asc** version has ten first-cycle captures. [Bank schematic](../simulations/inverter-taps/Inverter15.asc) · [Clock and Q plots](../results/figures/inverter-taps/Inverter_tap_comparison.png)
3. Open **InverterTap2Near.asc** and click **Run**. Plot V(clk2) and V(out2). Use **Select Steps** in the waveform window and choose **TDATA = 26.34 ps**. At step 4, the second clk2 rising crossing is about **79.74 ps** and the Q2 valley is about **85.49 ps** at **0.373 V**. The delay from the clock edge to the valley is **5.74 ps**. Use Ctrl+L for the clock times and the CSV for the measured valley. [Sweep schematic](../simulations/inverter-taps/InverterTap2Near.asc) · [Q2 dip plot](../results/figures/inverter-taps/Inverter_tap2_boundary.png) · [Sweep results](../results/measurements/inverter-taps/InverterTap2Near.csv)

## Verified results

| Circuit | First-cycle captures | Span of first clock crossings |
| --- | ---: | ---: |
| Approved fifteen-DFF ideal run from LTspice 26.0.1 | 14/15 | 1.515 ps |
| Fifteen-DFF ideal rerun in LTspice 24.0.12 | 13/15 | 1.500 ps |
| Ten DFFs with inverter clock taps | 10/10 | 59.87 ps |
| Fifteen DFFs with inverter clock taps | 14/15 | 94.83 ps |

The approved workbook matches the archived 15 clock and Q crossing pairs. It leaves Q1 out of its first-cycle plot because Q1 rose on the next clock. The local ideal rerun, made with braced width expressions for LTspice 24.0.12, moved the CLK2 crossing and Q2 also missed its first cycle. The standalone ten-DFF ideal baseline has a different data offset. [Approved archive timings](../results/measurements/inverter-taps/Approved15_archive.csv) · [Local ideal rerun](../results/measurements/inverter-taps/Ideal15_rerun.csv)

The physical bank has two CMOS inverters per delay cell. Each inverter uses 16 nm channel length and 24 nm NMOS and PMOS widths. Each inverter sheet starts from its corresponding partner Draft1. It uses the supplied DFF instances, labels, initial conditions, 0.7 V supply, and input pulses. Edit WCLK_N and WCLK_P on the top sheet to resize the clock inverters. Open ClockDelay.asc and ClockINV.asc to see the two stages and their transistors. Run settings are together at the left of each sheet. Edit the measurement include listed there to change the log measurements. Each clock has a 50 ps period. Adjacent clock spacings are 4.69–6.99 ps. Compare each Q against its own local clock because the full 15-tap delay spans about 1.9 clock periods. A valid first-cycle Q crosses 0.35 V, settles high and holds through the end of that cycle. [15-tap CSV](../results/measurements/inverter-taps/Inverter15.csv) · [10-tap CSV](../results/measurements/inverter-taps/Inverter10.csv)

The out2 sweep uses a 0.005 ps maximum timestep and isolates the response of the first inverter-driven tap. The closest tested first-cycle cases are 3.367 ps of data lead with capture and 3.362 ps with a crossing that fails to settle before the second clock. Dip delays use the second local 0.35 V clock crossing. The Q timing plot uses the first 80% Q crossing, consistent with the approved repeat-clock workbook. The sweep establishes the dip behavior at Q2. [Sweep data](../results/measurements/inverter-taps/InverterTap2Near.csv)
