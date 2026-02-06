# CNN Hardware/Software Co-Design

The Vivado project directory `Z7_ProcHDMI_axi_20/` has been removed due to:
- Xilinx IP core copyright notices

### Steps to Recreate

1. **Generate the HLS IP Core**:
```bash
cd ../../hls
catapult -f directives_cnn_opt.tcl
# This generates: cnn_hardware_opt.edf
```

2. **Copy netlist to IP repository**:
```bash
cp <catapult_output>/cnn_hardware_opt.edf ip_repo/axi_Z7_ProcHDMI/src/
```

3. **Create New Vivado Project**:
   - Launch Vivado
   - Create new RTL project
   - Target part: **xc7z020clg400-1** (Zybo Z7-20)
   - Add board files for Zybo Z7-20

4. **Create Block Design**:
   - Add ZYNQ7 Processing System
   - Configure PS: Enable UART, enable DDR
   - Add AXI interconnect
   - Import `cnn_hardware_opt.edf` as packaged IP
   - Add AXI BRAM controllers for image input and result output
   - Connect everything via AXI interconnect
   - Refer to `../../doc/system_hw_sw.png` for architecture

5. **Add Constraints**:
```bash
# Add constraint file
add_files ../../src/Zybo_Z7.xdc
```

6. **Synthesize & Implement**:
   - Run Synthesis
   - Run Implementation
   - Generate Bitstream

7. **Export Hardware**:
   - Export hardware platform (XSA file) for Vitis

### IP Repository Structure

The `ip_repo/axi_Z7_ProcHDMI/` directory contains the AXI-wrapped CNN accelerator IP:
- `src/cnn_hardware_opt.edf` - The HLS-generated netlist (must be regenerated)
- `component.xml` - IP core packaging metadata
- Other supporting files for AXI interface

## Integration with Vitis

After generating the XSA file:
1. Launch Vitis IDE
2. Create new platform project from the XSA
3. Create application project
4. Develop software to control the CNN accelerator via AXI
5. Build and deploy to Zybo Z7-20

## Reference

For the original system architecture, see:
- `../../doc/system_hw_sw.png` - Block diagram
- `../../README.md` - Main project documentation
