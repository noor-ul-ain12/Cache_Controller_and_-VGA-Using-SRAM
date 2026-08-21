
module single_port_sram
(
    input clk,
    input reset,
    input chip_enable,
    input write_enable,
    input read_enable,
    input [1:0] address,
    input data_in,
    output reg data_out
);

reg memory [0:3];
integer i;

always @(posedge clk)
begin
    if(reset)
    begin
        for(i=0;i<4;i=i+1)
            memory[i] <= 1'b0;

        data_out <= 1'b0;
    end

    else if(chip_enable)
    begin

        if(write_enable)
            memory[address] <= data_in;

        if(read_enable)
            data_out <= memory[address];

    end
end

endmodule
