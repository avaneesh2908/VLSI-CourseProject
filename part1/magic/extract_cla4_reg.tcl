# run inside magic:  magic -T SCN6M_DEEP.09 -noconsole   then   source extract_cla4_reg.tcl
# (or replace CLA4_REG by SIMD8_TOP / ADDREG8 / any block to extract it)
load CLA4_REG
select top cell
expand
drc check
drc count
extract all
ext2spice hierarchy off
ext2spice subcircuit top on
ext2spice cthresh 0
ext2spice rthresh 0
ext2spice format ngspice
ext2spice
puts "wrote CLA4_REG.spice  (now: sed -i -e 's/ nfet / CMOSN /' -e 's/ pfet / CMOSP /' CLA4_REG.spice)"
