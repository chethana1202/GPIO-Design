`include "definitions.v"

module gpio_top_tb();

reg pclk,presetn,psel,penable,pwrite;
reg [31:0] paddr,pwdata,aux_in;
reg ext_clk_pad_i;

wire [31:0] io_pad;

wire pready,irq;
wire [31:0] prdata;

reg io_flag;
reg [31:0] temp;

gpio_top DUT(.pclk(pclk),.presetn(presetn),.psel(psel),.penable(penable),
             .pwrite(pwrite),.paddr(paddr),.pwdata(pwdata),
             .aux_in(aux_in),.ext_clk_pad_i(ext_clk_pad_i),
             .io_pad(io_pad),.pready(pready),.irq(irq),.prdata(prdata));

assign io_pad = ~io_flag ? temp : 32'hz;

initial
begin
    pclk = 1'b0;
    forever #5 pclk = ~pclk;
end

initial
begin
    ext_clk_pad_i = 1'b0;
    forever #10 ext_clk_pad_i = ~ext_clk_pad_i;
end

task initialize();
    begin
        presetn = 1'b0;
        pwrite = 1'b0;
        paddr = 32'h0;
        pwdata = 32'h0;
        psel = 1'b0;
        penable = 1'b0;
        aux_in = 32'h0;
        temp = 32'h0;
        io_flag = 1'bx;
    end
endtask


//io_pad acting as output

task write(input [31:0] addr, data, aux);
    begin
        presetn = 1'b1;
        @(negedge pclk);
        paddr = addr;
        pwrite = 1'b1;
        psel = 1'b1;
        pwdata = data;
        aux_in =  aux;
        penable = 1'b0;
        @(negedge pclk);
        paddr = addr;
        pwrite = 1'b1;
        psel = 1'b1;
        pwdata = data;
        aux_in = aux;
        penable = 1'b1;
        @(negedge pclk);
    end
endtask

//read task when io_pad is acting as output or input

task read(input [31:0] addr);
    begin
        presetn = 1'b1;
        @(negedge pclk);
        paddr = addr;
        pwrite = 1'b0;
        psel = 1'b1;
        penable = 1'b0;
        @(negedge pclk);
        paddr = addr;
        pwrite = 1'b0;
        psel = 1'b1;
        penable = 1'b1;
        @(negedge pclk);
    end
endtask

initial
begin
    initialize();
    #10;

    $display("GPIO as output with aux_in");
    io_flag=1'b1;
    write(`GPIO_RGPIO_OE,32'hffff_ffff,32'h0000_0000);
    read(`GPIO_RGPIO_OE);
    write(`GPIO_RGPIO_AUX,32'hffff_ffff,32'hdaff_daff);
    read(`GPIO_RGPIO_AUX);
    write(`GPIO_RGPIO_OUT,32'habcd_abcd,32'hdaff_daff);
    read(`GPIO_RGPIO_OUT);
    @(negedge pclk);
    initialize();

    $display("GPIO as output with aux_in");
    io_flag=1'b1;
    write(`GPIO_RGPIO_OE,32'hffff_ffff,32'h0000_0000);
    read(`GPIO_RGPIO_OE);
    write(`GPIO_RGPIO_AUX,32'hffff_ffff,32'hffff_ffff);
    read(`GPIO_RGPIO_AUX);
    write(`GPIO_RGPIO_OUT,32'hdecd_abcd,32'hdffff_ffff);
    read(`GPIO_RGPIO_OUT);
    @(negedge pclk);
    initialize();

    $display("GPIO as output without aux_in");
    io_flag=1'b1;
    write(`GPIO_RGPIO_OE,32'hffff_ffff,32'h0000_0000);
    read(`GPIO_RGPIO_OE);
    write(`GPIO_RGPIO_AUX,32'h0000_0000,32'hdaff_daff);
    read(`GPIO_RGPIO_AUX);
    write(`GPIO_RGPIO_OUT,32'habcd_abcd,32'hdaff_daff);
    read(`GPIO_RGPIO_OUT);
    @(negedge pclk);
    initialize();

    $display("GPIO as input with sysclk");
    io_flag=1'b0;
    write(`GPIO_RGPIO_OE,32'h0000_0000,32'h0000_0000);
    read(`GPIO_RGPIO_OE);
    write(`GPIO_RGPIO_CTRL,32'h0000_0000,32'h0000_0000);
    read(`GPIO_RGPIO_CTRL);
    write(`GPIO_RGPIO_INTE,32'h0000_0000,32'h0000_0000);
    read(`GPIO_RGPIO_INTE);
    write(`GPIO_RGPIO_ECLK,32'h0000_0000,32'h0000_0000);
    read(`GPIO_RGPIO_ECLK);
    @(negedge pclk);
    temp = 32'hfacd_facd;
    read(`GPIO_RGPIO_IN);
    @(negedge pclk);
    initialize();

    $display("GPIO as input with ext_clk - posedge triggered");
    io_flag=1'b0;
    write(`GPIO_RGPIO_OE,32'h0000_0000,32'h0000_0000);
    read(`GPIO_RGPIO_OE);
    write(`GPIO_RGPIO_CTRL,32'h0000_0000,32'h0000_0000);
    read(`GPIO_RGPIO_CTRL);
    write(`GPIO_RGPIO_INTE,32'h0000_0000,32'h0000_0000);
    read(`GPIO_RGPIO_INTE);
    write(`GPIO_RGPIO_ECLK,32'hffff_ffff,32'h0000_0000);
    read(`GPIO_RGPIO_ECLK);
    write(`GPIO_RGPIO_NEC,32'h0000_0000,32'h0000_0000);
    read(`GPIO_RGPIO_NEC);
    @(negedge pclk);
    temp = 32'hdeff_deff;
    read(`GPIO_RGPIO_IN);
    @(negedge pclk);
    initialize();

    $display("GPIO as input with ext_clk - negedge triggered");
    io_flag=1'b0;
    write(`GPIO_RGPIO_OE,32'h0000_0000,32'h0000_0000);
    read(`GPIO_RGPIO_OE);
    write(`GPIO_RGPIO_CTRL,32'h0000_0000,32'h0000_0000);
    read(`GPIO_RGPIO_CTRL);
    write(`GPIO_RGPIO_INTE,32'h0000_0000,32'h0000_0000);
    read(`GPIO_RGPIO_INTE);
    write(`GPIO_RGPIO_ECLK,32'hffff_ffff,32'h0000_0000);
    read(`GPIO_RGPIO_ECLK);
    write(`GPIO_RGPIO_NEC,32'hffff_ffff,32'h0000_0000);
    read(`GPIO_RGPIO_NEC);
    @(negedge pclk);
    temp = 32'hfabc_dabc;
    read(`GPIO_RGPIO_IN);
    @(negedge pclk);
    initialize();
    
    $display("GPIO as input in interrupt mode with sysclk");
    io_flag=1'b0;
    write(`GPIO_RGPIO_OE,32'h0000_0000,32'h0000_0000);
    read(`GPIO_RGPIO_OE);
    write(`GPIO_RGPIO_PTRIG,32'h0000_ffff,32'h0000_0000);
    read(`GPIO_RGPIO_PTRIG);
    write(`GPIO_RGPIO_CTRL,32'h0000_0001,32'h0000_0000);
    read(`GPIO_RGPIO_CTRL);
    write(`GPIO_RGPIO_INTE,32'h0000_ffff,32'h0000_0000);
    read(`GPIO_RGPIO_INTE);
    write(`GPIO_RGPIO_INTS,32'h0000_0000,32'h0000_0000);
    read(`GPIO_RGPIO_INTS);
    write(`GPIO_RGPIO_ECLK,32'h0000_0000,32'h0000_0000);
    read(`GPIO_RGPIO_ECLK);
    @(negedge pclk);
    temp = 32'h0000_0000;
    read(`GPIO_RGPIO_IN);
    @(negedge pclk);
    temp = 32'h0000_ffff;
    read(`GPIO_RGPIO_IN);
    //write(`GPIO_RGPIO_CTRL,32'h0000_0001,32'h0000_0000);
    read(`GPIO_RGPIO_INTS);    
    read(`GPIO_RGPIO_CTRL);
    write(`GPIO_RGPIO_CTRL,32'h0000_0000,32'h0000_0000);
    @(negedge pclk);
    initialize();

    $display("GPIO as input in interrupt mode with ext_clk - negedge triggered");
    io_flag=1'b0;
    write(`GPIO_RGPIO_OE,32'h0000_0000,32'h0000_0000);
    read(`GPIO_RGPIO_OE);
    write(`GPIO_RGPIO_PTRIG,32'h0000_ff,32'h0000_0000);
    read(`GPIO_RGPIO_PTRIG);
    write(`GPIO_RGPIO_CTRL,32'h0000_0001,32'h0000_0000);
    read(`GPIO_RGPIO_CTRL);
    write(`GPIO_RGPIO_INTE,32'h0000_ff,32'h0000_0000);
    read(`GPIO_RGPIO_INTE);
    write(`GPIO_RGPIO_INTS,32'h0000_0000,32'h0000_0000);
    read(`GPIO_RGPIO_INTS);
    write(`GPIO_RGPIO_ECLK,32'hffff_ffff,32'h0000_0000);
    read(`GPIO_RGPIO_ECLK);
    write(`GPIO_RGPIO_NEC,32'hffff_ffff,32'h0000_0000);
    read(`GPIO_RGPIO_NEC);
    @(negedge pclk);
    temp = 32'h0000_0000;
    read(`GPIO_RGPIO_IN);
    @(negedge pclk);
    temp = 32'h0000_00ff;
    read(`GPIO_RGPIO_IN);
    read(`GPIO_RGPIO_INTS);    
    read(`GPIO_RGPIO_CTRL);
    write(`GPIO_RGPIO_INTS,32'h0000_0000,32'h0000_0000);
    write(`GPIO_RGPIO_CTRL,32'h0000_0002,32'h0000_0000);
    @(negedge pclk);
    initialize();

    $display("GPIO as bidirectional i/o");
    io_flag=1'b1;
    write(`GPIO_RGPIO_OE,32'h0000_ffff,32'h0000_0000);
    read(`GPIO_RGPIO_OE);
    write(`GPIO_RGPIO_AUX,32'h0000_0000,32'h0000_0000);
    read(`GPIO_RGPIO_AUX);
    write(`GPIO_RGPIO_OUT,32'h0000_abcd,32'h0000_0000);
    read(`GPIO_RGPIO_OUT);
    write(`GPIO_RGPIO_CTRL,32'h0000_0000,32'h0000_0000);
    read(`GPIO_RGPIO_CTRL);
    write(`GPIO_RGPIO_INTE,32'h0000_0000,32'h0000_0000);
    read(`GPIO_RGPIO_INTE);
    write(`GPIO_RGPIO_ECLK,32'h0000_0000,32'h0000_0000);
    read(`GPIO_RGPIO_ECLK);
    io_flag=1'b0;
    @(negedge pclk);
    temp = 32'h5432_zzzz;
    read(`GPIO_RGPIO_IN);
    @(negedge pclk);
    initialize();

    $display("Invalid address selection");
    write(32'h50,32'hfeac_feac,32'h0000_0000);
    //enable to idle
    psel = 1'b0;
    read(32'h50);
    initialize();
    //idle to setup
    presetn = 1'b1;
    @(negedge pclk);
    paddr = 32'h30;
    pwrite = 1'b1;
    pwdata = 32'hfdca_fdca;
    psel = 1'b1;
    penable = 1'b0;
    //setup to idle
    @(negedge pclk);
    presetn = 1'b0;
    @(negedge pclk);
    initialize();

    #50 $finish;
end

initial
    $monitor("presetn=%0b,psel=%0b,penable=%0b,pwrite=%0b,paddr=%0h,pwdata=%0h,aux_in=%0h,pready=%0b,irq=%0b,prdata=%0h,io_pad=%0h",presetn,psel,penable,pwrite,paddr,pwdata,aux_in,pready,irq,prdata,io_pad);

endmodule
