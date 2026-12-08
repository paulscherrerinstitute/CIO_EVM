# 10 MHz reference clock generator
# Input:  124.913 MHz
# Output: 10.00000008194 MHz
# Error:  +8.19 ppb

create_ip -name clk_wiz \
          -vendor xilinx.com \
          -library ip \
          -version 6.0 \
          -module_name clk_wiz_ref10mhz

set_property -dict [list \
    CONFIG.PRIMITIVE {MMCM} \
    CONFIG.PRIM_IN_FREQ {124.913} \
    CONFIG.PRIM_SOURCE {No_buffer} \
    CONFIG.CLKOUT1_REQUESTED_OUT_FREQ {10} \
    CONFIG.CLKOUT1_DRIVES {Buffer} \
    CONFIG.USE_PHASE_ALIGNMENT {false} \
    CONFIG.USE_RESET {true} \
    CONFIG.RESET_TYPE {ACTIVE_HIGH} \
    CONFIG.USE_LOCKED {true} \
    CONFIG.OVERRIDE_MMCM {true} \
    CONFIG.MMCM_DIVCLK_DIVIDE {12} \
    CONFIG.MMCM_CLKFBOUT_MULT_F {122.125} \
    CONFIG.MMCM_CLKOUT0_DIVIDE_F {127.125} \
] [get_ips clk_wiz_ref10mhz]
