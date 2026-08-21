
module cache_top(
    input clk,
    input reset,

    output hsync,
    output vsync,
    output [7:0] red,
    output [7:0] green,
    output [7:0] blue
);

wire chip_enable;
wire read_enable;
wire [11:0] address;
wire [7:0] pixel_data;

wire cache_data;
wire cache_hit;
wire cache_miss;
wire cache_valid;

wire fb_chip_enable;
wire fb_write_enable;
wire fb_read_enable;

assign fb_chip_enable  = chip_enable;
assign fb_read_enable  = read_enable;
assign fb_write_enable = 1'b0;

cache_controller CACHE (
    .clk(clk),
    .reset(reset),
    .chip_enable(chip_enable),
    .write_enable(1'b0),
    .way_select(1'b0),
    .tag(address[11]),
    .set(address[0]),
    .data_in(1'b0),
    .data_out(cache_data),
    .hit(cache_hit),
    .miss(cache_miss),
    .valid(cache_valid)
);

frame_buffer_sram FRAMEBUF (
    .clk(clk),
    .reset(reset),
    .chip_enable(fb_chip_enable),
    .write_enable(fb_write_enable),
    .read_enable(fb_read_enable),
    .address(address),
    .data_in(8'h00),
    .data_out(pixel_data)
);

vga_controller VGA (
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

endmodule