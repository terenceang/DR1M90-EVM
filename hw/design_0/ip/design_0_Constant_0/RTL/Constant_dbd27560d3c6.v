
module Constant_dbd27560d3c6#
    (
    parameter WIDTH = 3,
    parameter OUT_MODE = 1
    )
    (
    output [WIDTH-1:0]  dout
    );

assign dout = OUT_MODE;

endmodule
