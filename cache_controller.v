module cache_controller(
    input clk,
    input reset,
    input chip_enable,
    input write_enable,
    input way_select,
    input tag,
    input set,
    input data_in,
    output reg data_out,
    output reg hit,
    output reg miss,
    output reg valid
);

wire way0_data;
wire way1_data;

reg way0_tag [0:1];
reg way1_tag [0:1];

reg way0_valid [0:1];
reg way1_valid [0:1];

integer i;

single_port_sram way0(
    .clk(clk),
    .reset(reset),
    .chip_enable(chip_enable),
    .write_enable(write_enable && (way_select==0)),
    .read_enable(~write_enable),
    .address({1'b0,set}),
    .data_in(data_in),
    .data_out(way0_data)
);

single_port_sram way1(
    .clk(clk),
    .reset(reset),
    .chip_enable(chip_enable),
    .write_enable(write_enable && (way_select==1)),
    .read_enable(~write_enable),
    .address({1'b0,set}),
    .data_in(data_in),
    .data_out(way1_data)
);

always @(posedge clk)
begin

    if(reset)
    begin

        for(i=0;i<2;i=i+1)
        begin
            way0_valid[i] <= 0;
            way1_valid[i] <= 0;
            way0_tag[i] <= 0;
            way1_tag[i] <= 0;
        end

        data_out <= 0;
        hit <= 0;
        miss <= 0;
        valid <= 0;

    end

    else if(chip_enable)
    begin

        if(write_enable)
        begin

            if(way_select==0)
            begin
                way0_tag[set] <= tag;
                way0_valid[set] <= 1;
            end
            else
            begin
                way1_tag[set] <= tag;
                way1_valid[set] <= 1;
            end

            hit <= 0;
            miss <= 0;
            valid <= 0;
        end

        else
        begin

            if(way0_valid[set] && (way0_tag[set]==tag))
            begin
                data_out <= way0_data;
                hit <= 1;
                miss <= 0;
                valid <= 1;
            end

            else if(way1_valid[set] && (way1_tag[set]==tag))
            begin
                data_out <= way1_data;
                hit <= 1;
                miss <= 0;
                valid <= 1;
            end

            else
            begin
                data_out <= 0;
                hit <= 0;
                miss <= 1;
                valid <= 0;
            end

        end

    end

    else
    begin
        hit <= 0;
        miss <= 0;
        valid <= 0;
        data_out <= 0;
    end

end

endmodule
