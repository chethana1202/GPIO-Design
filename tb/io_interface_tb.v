module io_interface_tb();

reg [31:0] out_pad_o;
reg [31:0] oen_padoen_o;
wire [31:0] io_pad;
reg [31:0] temp;                                              
wire [31:0] in_pad_i;

reg ext_clk_pad_i;
wire gpio_eclk;

reg io_flag;

assign io_pad = ~io_flag ? temp : 32'hz;

io_interface DUT(.out_pad_o(out_pad_o),.oen_padoen_o(oen_padoen_o),.io_pad(io_pad),.in_pad_i(in_pad_i),.ext_clk_pad_i(ext_clk_pad_i),.gpio_eclk(gpio_eclk));

initial
begin
    ext_clk_pad_i=1'b0;
    forever #5 ext_clk_pad_i=~ext_clk_pad_i;
end


task initialize();
    begin
        oen_padoen_o=32'd0;
        out_pad_o=32'd0;
    end
endtask

//io_pad as output
task stimulus1(input [31:0] m, n);
    begin
        io_flag=1'b1;
        oen_padoen_o=m;
        out_pad_o=n;
    end
endtask

//io_pad as input
task stimulus2(input [31:0] m, n);
    begin
        io_flag=1'b0;
        oen_padoen_o=m;
        temp=n;
    end
endtask

initial
begin
   initialize();
    //#10;
    stimulus1(32'hffff_ffff,32'hfacd);
    #10;
    stimulus2(32'h0000_0000,32'habcd);
    #10;
    stimulus1(32'hffff_ffff,32'hffff_ffff);
    #10;
    stimulus2(32'h0000_0000,32'hffff_ffff);
    #50 $finish;
end

initial
    $monitor("out_pad_o=%0h,oen_padoen_o=%0h,io_pad=%0h,in_pad_i=%0h,ext_clk_pad_i=%0b,gpio_eclk=%0b,time=%0t",out_pad_o,oen_padoen_o,io_pad,in_pad_i,ext_clk_pad_i,gpio_eclk,$time);

 endmodule
