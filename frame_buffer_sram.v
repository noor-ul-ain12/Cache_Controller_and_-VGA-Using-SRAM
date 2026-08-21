module frame_buffer_sram #(
    parameter ADDR_WIDTH = 12,
    parameter DATA_WIDTH = 8
)(
    input clk,
    input reset,
    input chip_enable,
    input write_enable,
    input read_enable,
    input [ADDR_WIDTH-1:0] address,
    input [DATA_WIDTH-1:0] data_in,
    output reg [DATA_WIDTH-1:0] data_out
);

reg [DATA_WIDTH-1:0] memory [0:(1<<ADDR_WIDTH)-1];

integer i;

always @(posedge clk)
begin
    if(reset)
    begin
        for(i=0;i<(1<<ADDR_WIDTH);i=i+1)
        begin
            memory[i] <= 0;
        end
        data_out <= 0;
    end
    else if(chip_enable)
    begin
        if(write_enable)
        begin
            memory[address] <= data_in;
        end

        if(read_enable)
        begin
            data_out <= memory[address];
        end
    end
end

endmodule
