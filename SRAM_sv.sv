`timescale 1ns / 1ps



// module SRAM_sv#(
//     parameter DEPTH = 4,
//     parameter WIDTH =8,
//     parameter DEPTH_LOG = $clog2(DEPTH)


// )(
//     input clk,
//     input rst,

//     input we,
//     input [WIDTH-1 : 0] wdata,     //8비트
//     input logic [DEPTH_LOG -1 : 0] addr,  //addr 2비트 

//     output [WIDTH -1 :0] rdata //rdata아 8비트
//     );

//     logic [WIDTH-1 : 0] mem [0 : DEPTH-1];
//     assign rdata = mem[addr];
//     always_ff @(posedge clk or posedge rst) begin
//         if (rst) begin

//             for (int i = 0; i < DEPTH; i++) mem[i] <= 0;
//         end else if (we) begin
//             mem[addr] <= wdata; 
//         end
//     end

// endmodule





module SRAM_sv (

    input clk,
  

    input             we,
    input       [7:0] wdata,  //8비트
    input logic [3:0] addr,   //addr 2비트 

    output [7 : 0] rdata
);

    logic [7:0] ram[0 : 15];


    always_ff @(posedge clk) begin

        if (we) begin
            ram[addr] <= wdata;
        end
    end

    assign rdata = ram[addr];
endmodule
