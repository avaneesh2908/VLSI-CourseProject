# Part II post-layout: extract the three cells the SIMD testbench instantiates (flat, one .subckt each)
foreach c {ADDREG8 CGATE_TG INV_LOAD} {
  load $c
  select top cell
  expand
  extract all
  ext2spice hierarchy off
  ext2spice subcircuit top on
  ext2spice cthresh 0
  ext2spice rthresh 0
  ext2spice format ngspice
  ext2spice
  puts "wrote $c.spice"
}
puts "now: sed -i -e 's/ nfet / CMOSN /' -e 's/ pfet / CMOSP /' ADDREG8.spice CGATE_TG.spice INV_LOAD.spice"
