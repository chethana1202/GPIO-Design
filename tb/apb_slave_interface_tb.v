module apb_slave_interface_tb();

reg pclk,presetn,psel,penable,pwrite,gpio_inta_o;
reg [31:0] paddr;
reg [31:0] pwdata;
reg [31:0] gpio_dat_o;

wire pready;
wire sysclk,sysrst,gpio_we,irq;
wire [31:0] gpio_addr;
wire [31:0] gpio_dat_i;
wire [31:0] prdata;

apb_slave_interface DUT(.pclk(pclk),.presetn(presetn),.psel(psel),.penable(penable),.pwrite(pwrite),.gpio_inta_o(gpio_inta_o),
                   .paddr(paddr),.pwdata(pwdata),.prdata(prdata),.gpio_dat_o(gpio_dat_o),.pready(pready),.sysclk(sysclk),.sysrst(sysrst),
                   .gpio_we(gpio_we),.irq(irq),.gpio_addr(gpio_addr),.gpio_dat_i(gpio_dat_i));

initial
begin
    pclk=1'b0;
    forever #5 pclk=~pclk;
end

task initialize();
    begin
        {presetn,psel,penable,pwrite,gpio_inta_o} = 5'b0;
        paddr=32'd0;
        pwdata=32'd0;
        gpio_dat_o=32'd0;
    end
endtask

/*task write();
    begin
        presetn=1'b1;
        @(negedge pclk);
        paddr=32'h4;
        pwrite=1'b1;
        psel=1'b1;
        pwdata=32'habcd;
        @(negedge pclk);
        penable=1'b1;
        gpio_inta_o=1'b1;
        @(negedge pclk);
        @(negedge pclk);
        psel=1'b0;
    end
endtask*/

task write();
    begin
        presetn=1'b1;
        @(negedge pclk);
        //idle to setup
        paddr=32'h4;
        pwrite=1'b1;
        pwdata=32'habcd;
        psel=1'b1;
        penable=1'b0;
        @(negedge pclk);
        //setup to enable
        paddr=32'h4;
        pwrite=1'b1;
        pwdata=32'habcd;
        psel=1'b1;
        penable=1'b1;
        @(negedge pclk);
        //enable to idle
        psel=1'b0;
    end
endtask


task write1();
    begin
        presetn=1'b1;
        @(negedge pclk);
        //idle to setup
        paddr=32'h14;
        pwrite=1'b1;
        pwdata=32'hdacb;
        psel=1'b1;
        penable=1'b0;
        @(negedge pclk);
        //setup to enable
        paddr=32'h14;
        pwrite=1'b1;
        pwdata=32'hdacb;
        psel=1'b1;
        penable=1'b1;
        @(negedge pclk);
        //enable to setup
        psel=1'b1;
    end
endtask

task read();
    begin
        presetn=1'b1;
        @(negedge pclk);
        //idle to setup
        paddr=32'h20;
        pwrite=1'b0;
        psel=1'b1;
        penable=1'b0;
        @(negedge pclk);
        //setup to enable
        paddr=32'h20;
        pwrite=1'b0;
        gpio_dat_o=32'hdaff;
        psel=1'b1;
        penable=1'b1;
        @(negedge pclk);
        //enable to idle
        psel=1'b0;
    end
endtask


task read1();
    begin
        presetn=1'b1;
        @(negedge pclk);
        //idle to setup
        paddr=32'h50;
        pwrite=1'b0;
        psel=1'b1;
        penable=1'b0;
        @(negedge pclk);
        //setup to enable
        paddr=32'h50;
        pwrite=1'b0;
        gpio_dat_o=32'hfedd;
        psel=1'b1;
        penable=1'b1;
        @(negedge pclk);
        //enable to setup
        psel=1'b1;
    end
endtask

initial
begin
    initialize();
    #10;
    write();
    read();
    write1();
    read1();
    presetn=1'b1;
    @(negedge pclk);
    //idle to setup
    paddr=32'h20;
    pwrite=1'b0;
    psel=1'b1;
    penable=1'b0;
    //setup to idle
    @(negedge pclk);
    presetn=1'b0;

    #50 $finish;
end

initial
    $monitor("presetn=%0b,paddr=%0h,pwrite=%0b,pwdata=%0d,psel=%0b,penable=%0b,pready=%0b,prdata=%0d,irq=%0b,sysrst=%0b,gpio_we=%0b,gpio_addr=%0h,gpio_dat_i=%0d,gpio_dat_o=%0d,gpio_inta_o=%0b,time=%0t",presetn,paddr,pwrite,pwdata,psel,penable,pready,prdata,irq,sysrst,gpio_we,gpio_addr,gpio_dat_i,gpio_dat_o,gpio_inta_o,$time);

endmodule
