`timescale 1ns/1ps
// Self-checking testbench: annotated directed vectors + exhaustive 2^17 sweep for BOTH modes
module tb_simd8;
    reg  [7:0] a, b; reg cin, mode;
    wire [7:0] sum; wire co_lo, co_hi;
    integer i, m, errors = 0;
    reg [8:0] exp8; reg [4:0] exp_lo, exp_hi;
    simd_adder8 dut (.a(a), .b(b), .cin(cin), .simd_mode(mode), .sum(sum), .cout_lo(co_lo), .cout_hi(co_hi));

    task check; begin
        #2;
        if (mode == 0) begin
            exp8 = a + b + cin;
            if ({co_hi, sum} !== exp8) begin errors = errors + 1;
                $display("FAIL M0 a=%h b=%h c=%b got %b%h exp %b%h", a, b, cin, co_hi, sum, exp8[8], exp8[7:0]); end
        end else begin
            exp_lo = a[3:0] + b[3:0] + cin;
            exp_hi = a[7:4] + b[7:4];            // no carry-in to upper nibble in dual mode
            if ({co_lo, sum[3:0]} !== exp_lo || {co_hi, sum[7:4]} !== exp_hi) begin errors = errors + 1;
                $display("FAIL M1 a=%h b=%h c=%b got hi=%b%h lo=%b%h", a, b, cin, co_hi, sum[7:4], co_lo, sum[3:0]); end
        end
    end endtask

    initial begin
        $dumpfile("tb_simd8.vcd"); $dumpvars(0, tb_simd8);
        mode = 0; a = 8'hFF; b = 8'h00; cin = 0; #10; check;   // T1: 8-bit, no carry          -> S=FF
        cin = 1; #10; check;                                   // T2: 8-bit worst case         -> S=00, cout_hi=1
        a = 8'h0F; b = 8'h01; cin = 0; #10; check;             // T3: carry crosses nibble     -> S=10
        mode = 1; #10; check;                                  // T4: dual, same operands      -> lo=0 carry, hi=0 (no crossing)
        a = 8'hFF; b = 8'h00; cin = 1; #10; check;             // T5: dual, lo overflows, hi=F
        a = 8'hFF; b = 8'h01; cin = 0; #10; check;             // T6: dual, lo overflow, hi=F
        a = 8'hAA; b = 8'h55; cin = 1; #10; check;             // T7: dual, alternating pattern
        for (m = 0; m < 2; m = m + 1) begin
            mode = m[0];
            for (i = 0; i < 131072; i = i + 1) begin
                {cin, a, b} = i[16:0]; check;
            end
        end
        if (errors == 0) $display("PASS tb_simd8: directed + 2*131072 exhaustive vectors correct");
        else             $display("FAIL tb_simd8: %0d errors", errors);
        $finish;
    end
endmodule
