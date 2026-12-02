// 4-bit Carry Look-Ahead adder (combinational, dataflow)
// pi = ai ^ bi ; gi = ai & bi ; c(i+1) = gi | pi&ci (fully expanded -> no ripple)
module cla4 (
    input  [3:0] a, b,
    input        cin,
    output [3:0] sum,
    output       cout
);
    wire [3:0] p = a ^ b;
    wire [3:0] g = a & b;
    wire c1 = g[0] | (p[0] & cin);
    wire c2 = g[1] | (p[1] & g[0]) | (p[1] & p[0] & cin);
    wire c3 = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & cin);
    wire c4 = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0])
                   | (p[3] & p[2] & p[1] & p[0] & cin);
    assign sum  = p ^ {c3, c2, c1, cin};
    assign cout = c4;
endmodule
