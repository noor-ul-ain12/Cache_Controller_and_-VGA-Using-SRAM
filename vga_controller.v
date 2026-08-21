
module vga_controller(
    input clk,
    input reset,
    output reg hsync,
    output reg vsync,
    output reg chip_enable,
    output reg read_enable,
    output reg [11:0] address,
    input [7:0] pixel_data,
    output reg [7:0] red,
    output reg [7:0] green,
    output reg [7:0] blue
);

parameter H_VISIBLE = 640;
parameter H_FRONT = 16;
parameter H_SYNC = 96;
parameter H_BACK = 48;
parameter H_TOTAL = 800;

parameter V_VISIBLE = 480;
parameter V_FRONT = 10;
parameter V_SYNC = 2;
parameter V_BACK = 33;
parameter V_TOTAL = 525;

reg [9:0] h_count;
reg [9:0] v_count;

always @(posedge clk)
begin

    if(reset)
    begin
        h_count <= 0;
        v_count <= 0;
        hsync <= 1;
        vsync <= 1;
        chip_enable <= 0;
        read_enable <= 0;
        address <= 0;
        red <= 0;
        green <= 0;
        blue <= 0;
    end

    else
    begin

        if(h_count == H_TOTAL-1)
        begin
            h_count <= 0;

            if(v_count == V_TOTAL-1)
                v_count <= 0;
            else
                v_count <= v_count + 1;
        end
        else
            h_count <= h_count + 1;

        hsync <= ~((h_count >= H_VISIBLE + H_FRONT) &&
                   (h_count < H_VISIBLE + H_FRONT + H_SYNC));

        vsync <= ~((v_count >= V_VISIBLE + V_FRONT) &&
                   (v_count < V_VISIBLE + V_FRONT + V_SYNC));

        if(h_count < H_VISIBLE && v_count < V_VISIBLE)
        begin
            chip_enable <= 1;
            read_enable <= 1;

            address <= {v_count[5:0],h_count[5:0]};

            red <= pixel_data;
            green <= pixel_data;
            blue <= pixel_data;
        end
        else
        begin
            chip_enable <= 0;
            read_enable <= 0;

            red <= 0;
            green <= 0;
            blue <= 0;
        end

    end

end

endmodule