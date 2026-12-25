
module RAM(
    input clk,
    input rst,
    input wr_enb,

    input [2:0] wr_adr,
    input [2:0] rd_adr,

    input [7:0] data_in,
    output reg [7:0] data_out
);

    reg [7:0] mem [7:0];
    integer i;

    always @(posedge clk or posedge rst)
    begin
        if (rst)
        begin
            for (i = 0; i < 8; i = i + 1)
                mem[i] <= 8'b0;

            data_out <= 8'b0;
        end

        else if (wr_enb)
        begin
            mem[wr_adr] <= data_in;
        end

        else
        begin
            data_out <= mem[rd_adr];
        end
    end

endmodule
