# Convolution Edge Detection Design

The Vivado project directory `Z7_MC_HDMI_proc_20/` has been removed due to:
- Xilinx IP core copyright notices

### Steps to Recreate

1. **Generate the HLS IP Core**:
```bash
cd ../../hls
catapult -f directives_conv.tcl
# This generates edge detection netlists
```

2. **Copy netlists to IP repository**:
```bash
cp <catapult_output>/edge_detection.edf ip_repo/MC_HDMI_proc/src/
cp <catapult_output>/MC_HDMI_RAM_syn.edf ip_repo/MC_HDMI_proc/src/
```

3. **Create New Vivado Project**:
   - Launch Vivado
   - Create new RTL project
   - Target part: **xc7z020clg400-1** (Zybo Z7-20)

4. **Create Block Design**:
   - Add ZYNQ7 Processing System
   - Import edge detection IP from `ip_repo/MC_HDMI_proc/`
   - Add HDMI interface components
   - Add AXI interconnect and memory controllers
   - Connect via AXI

5. **Add Constraints**:
   - HDMI timing constraints
   - Pin assignments for Zybo Z7
   - Clock constraints

6. **Build Project**:
   - Run Synthesis
   - Run Implementation  
   - Generate Bitstream

## IP Repository Structure

The `ip_repo/MC_HDMI_proc/` directory contains:
- `src/edge_detection.edf` - Edge detection netlist (must be regenerated)
- `src/MC_HDMI_RAM_syn.edf` - HDMI RAM controller (must be regenerated)
- `component.xml` - IP packaging metadata

## Related Files

- `build_CNN_Ref_Emulation.tcl` - TCL script for CNN reference emulation build
- `CNN_Ref_Emulation.vhd` - VHDL wrapper for CNN reference design

## Note

This design was primarily for learning and testing. The main CNN implementation is in:
```
../CNN_HW_SW/
```

Refer to that directory and the main README for the complete CNN system.
