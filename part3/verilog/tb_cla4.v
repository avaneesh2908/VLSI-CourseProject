`timescale 1ns/1ps
// Exhaustive self-checking testbench: all 2^9 = 512 (a,b,cin) combinations
module tb_cla4;
    reg  [3:0] a, b; reg cin;
    wire [3:0] sum; wire cout;
    integer i, errors = 0;
    reg [4:0] exp;
    cla4 dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));
    initial begin
        $dumpfile("tb_cla4.vcd"); $dumpvars(0, tb_cla4);
        a = 4'hF; b = 4'h0; cin = 0; #10;     // directed worst case: ripple through all bits
        cin = 1; #10;                         // S=0000, cout=1
        for (i = 0; i < 512; i = i + 1) begin
            {cin, a, b} = i[8:0]; #5;
            exp = a + b + cin;
            if ({cout, sum} !== exp) begin
                errors = errors + 1;
                $display("FAIL a=%h b=%h cin=%b -> %b%h (exp %b%h)", a, b, cin, cout, sum, exp[4], exp[3:0]);
            end
        end
        if (errors == 0) $display("PASS tb_cla4: all 512 vectors correct");
        else             $display("FAIL tb_cla4: %0d errors", errors);
        $finish;
    end
endmodule
