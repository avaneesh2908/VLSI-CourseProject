// Fig. 1(i): input registers -> CLA -> output registers (single clock)
module cla4_reg (
    input        clk,
    input  [3:0] a, b,
    input        cin,
    output reg [3:0] sum,
    output reg       cout
);
    reg [3:0] a_q, b_q; reg cin_q;
    wire [3:0] s_w; wire c_w;
    always @(posedge clk) begin a_q <= a; b_q <= b; cin_q <= cin; end
    cla4 u_cla (.a(a_q), .b(b_q), .cin(cin_q), .sum(s_w), .cout(c_w));
    always @(posedge clk) begin sum <= s_w; cout <= c_w; end
endmodule
