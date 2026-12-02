// SIMD-reconfigurable 8-bit adder built from two cla4 instances
// simd_mode = 0 : single 8-bit adder  (cout of CLA0 -> cin of CLA1)
// simd_mode = 1 : two independent 4-bit adders (inter-block carry forced to 0)
module simd_adder8 (
    input  [7:0] a, b,
    input        cin,        // carry into CLA0
    input        simd_mode,
    output [7:0] sum,
    output       cout_lo,    // carry out of CLA0 (valid in both modes)
    output       cout_hi     // carry out of CLA1
);
    wire c_mid = cout_lo & ~simd_mode;   // carry-gating cell
    cla4 cla0 (.a(a[3:0]), .b(b[3:0]), .cin(cin),   .sum(sum[3:0]), .cout(cout_lo));
    cla4 cla1 (.a(a[7:4]), .b(b[7:4]), .cin(c_mid), .sum(sum[7:4]), .cout(cout_hi));
endmodule
