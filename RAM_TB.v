
module tb_RAM;

    reg clk, rst, wr_enb;
    reg [2:0] wr_adr, rd_adr;
    reg [7:0] data_in;

    wire [7:0] data_out;

    // RAM instantiation
    RAM uut (
        .clk(clk),
        .rst(rst),
        .wr_enb(wr_enb),
        .wr_adr(wr_adr),
        .rd_adr(rd_adr),
        .data_in(data_in),
        .data_out(data_out)
    );

    // Clock generation
    initial
    begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial
    begin
        $dumpfile("ram.vcd");
        $dumpvars(0, tb_RAM);

        $monitor("Time=%0t | Reset=%b | Write Enable=%b | Write Address=%d | Read Address=%d | Data In=%h | Data Out=%h",
                 $time, rst, wr_enb, wr_adr, rd_adr, data_in, data_out);

        // RESET
        rst = 1;
        wr_enb = 0;
        wr_adr = 0;
        rd_adr = 0;
        data_in = 0;

        #10 rst = 0;

        // WRITE DATA INTO ADDRESS 2
        #10;
        wr_enb = 1;
        wr_adr = 2;
        data_in = 8'hA5;

        // WRITE DATA INTO ADDRESS 4
        #10;
        wr_adr = 4;
        data_in = 8'h3C;

        // READ ADDRESS 2
        #10;
        wr_enb = 0;
        rd_adr = 2;

        // READ ADDRESS 4
        #10;
        rd_adr = 4;

        // READ ADDRESS 2 AGAIN
        #10;
        rd_adr = 2;

        #20;
        $finish;
    end

endmodule
