
module tb_cache_controller;

reg clk;
reg reset;
reg chip_enable;
reg write_enable;
reg way_select;
reg tag;
reg set;
reg data_in;

wire data_out;
wire hit;
wire miss;
wire valid;

cache_controller DUT(
    .clk(clk),
    .reset(reset),
    .chip_enable(chip_enable),
    .write_enable(write_enable),
    .way_select(way_select),
    .tag(tag),
    .set(set),
    .data_in(data_in),
    .data_out(data_out),
    .hit(hit),
    .miss(miss),
    .valid(valid)
);

always #5 clk = ~clk;

initial
begin
    clk = 0;
    reset = 1;
    chip_enable = 0;
    write_enable = 0;
    way_select = 0;
    tag = 0;
    set = 0;
    data_in = 0;

    #20;

    reset = 0;
    chip_enable = 1;

    write_enable = 1;
    way_select = 0;
    set = 0;
    tag = 0;
    data_in = 1;

    #10;

    write_enable = 0;

    #10;

    set = 0;
    tag = 1;

    #10;

    write_enable = 1;
    way_select = 1;
    set = 1;
    tag = 1;
    data_in = 0;

    #10;

    write_enable = 0;

    #10;

    set = 1;
    tag = 0;

    #10;

    chip_enable = 0;

    #10;

    $stop;
end

initial
begin
    $monitor("Time=%0t CE=%b WE=%b WAY=%b SET=%b TAG=%b DATA=%b OUT=%b HIT=%b MISS=%b VALID=%b",
             $time,chip_enable,write_enable,way_select,set,tag,data_in,data_out,hit,miss,valid);
end

endmodule