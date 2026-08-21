module tb_vga_controller;

reg clk;
reg reset;

wire hsync;
wire vsync;

wire chip_enable;
wire read_enable;
wire [11:0] address;

wire [7:0] pixel_data;

wire [7:0] red;
wire [7:0] green;
wire [7:0] blue;

reg write_enable;
reg [11:0] write_address;
reg [7:0] write_data;

frame_buffer_sram framebuffer(
    .clk(clk),
    .reset(reset),
    .chip_enable(chip_enable | write_enable),
    .write_enable(write_enable),
    .read_enable(read_enable),
    .address(write_enable ? write_address : address),
    .data_in(write_data),
    .data_out(pixel_data)
);

vga_controller DUT(
    .clk(clk),
    .reset(reset),
    .hsync(hsync),
    .vsync(vsync),
    .chip_enable(chip_enable),
    .read_enable(read_enable),
    .address(address),
    .pixel_data(pixel_data),
    .red(red),
    .green(green),
    .blue(blue)
);

always #20 clk = ~clk;

initial
begin
    clk = 0;
    reset = 1;

    write_enable = 0;
    write_address = 0;
    write_data = 0;

    #100;
    reset = 0;

    write_enable = 1;

    write_address = 12'd0;
    write_data = 8'hFF;
    #40;

    write_address = 12'd1;
    write_data = 8'hAA;
    #40;

    write_address = 12'd2;
    write_data = 8'h55;
    #40;

    write_address = 12'd3;
    write_data = 8'h0F;
    #40;

    write_enable = 0;

    #5000;

    $stop;
end

initial
begin
    $monitor("Time=%0t Addr=%d Pixel=%h HSYNC=%b VSYNC=%b R=%h G=%h B=%h",
             $time,
             address,
             pixel_data,
             hsync,
             vsync,
             red,
             green,
             blue);
end

endmodule
