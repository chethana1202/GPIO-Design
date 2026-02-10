`include "definitions.v"

module register_tb();

reg sysclk,sysrst,gpio_we;
reg [31:0] gpio_addr;
reg [31:0] gpio_dat_i;
reg [31:0] aux_i;
reg [31:0] in_pad_i;
reg gpio_eclk;

wire [31:0] gpio_dat_o;
wire gpio_inta_o;
wire [31:0] out_pad_o;
wire [31:0] oen_padoen_o;

register DUT(.sysclk(sysclk),.sysrst(sysrst),.gpio_we(gpio_we),.gpio_addr(gpio_addr),.gpio_dat_i(gpio_dat_i),.aux_i(aux_i),.in_pad_i(in_pad_i),.gpio_eclk(gpio_eclk),.gpio_dat_o(gpio_dat_o),.gpio_inta_o(gpio_inta_o),.out_pad_o(out_pad_o),.oen_padoen_o(oen_padoen_o));

initial
begin
    sysclk = 1'b0;
    forever #5 sysclk = ~sysclk;
end

initial
begin
    gpio_eclk = 1'b0;
    forever #10 gpio_eclk = ~gpio_eclk;
end

task initialize();
    begin
    	sysrst = 1'b0;
    	gpio_addr = 32'h0;
        gpio_we = 1'b1;
    	gpio_dat_i = 32'h0;
    	aux_i = 32'h0;
    	//in_pad_i = 32'h0;
    end
endtask

//GPIO as output

task io_output_write(input [31:0] addr, data);
    begin
	sysrst = 1'b1;
	@(negedge sysclk);
	gpio_addr = addr;
	gpio_we = 1'b1;
	gpio_dat_i = data;
	@(negedge sysclk);
    //gpio_we = 1'b0;
    end
endtask

task io_output_read(input [31:0] addr);
    begin
	sysrst = 1'b1;
	@(negedge sysclk);
	gpio_we = 1'b0;
	gpio_addr = addr;
	@(negedge sysclk);
    end
endtask

// GPIO as input

task io_input(input [31:0] addr, data);
    begin
	sysrst = 1'b1;
	@(negedge sysclk);
	gpio_addr = addr;
	in_pad_i = data;
	@(negedge sysclk);
    end
endtask

task io_input_read(input [31:0] addr);
    begin
	sysrst = 1'b1;
	@(negedge sysclk);
	gpio_we = 1'b0;
	gpio_addr = addr;
	@(negedge sysclk);
    end
endtask

//Control register

task ctrl_write(input [31:0] addr, input [31:0] data);
    begin
	sysrst = 1'b1;
	@(negedge sysclk);
	gpio_we = 1'b1;
	gpio_addr = addr;
	gpio_dat_i = data;
	@(negedge sysclk);
    //gpio_we = 1'b0;
    end
endtask

task ctrl_read(input [31:0] addr);
    begin
	sysrst = 1'b1;
	@(negedge sysclk);
	gpio_we = 1'b0;
	gpio_addr = addr;
	@(negedge sysclk);
    end
endtask

initial
begin
    initialize();
    #10;

    $display("GPIO as output without aux_i");
    io_output_write(`GPIO_RGPIO_OE,32'hffff_ffff);
    io_output_read(`GPIO_RGPIO_OE);
    io_output_write(`GPIO_RGPIO_AUX,32'h0000_0000);
    io_output_read(`GPIO_RGPIO_AUX);
    aux_i = 32'hdaff_daff;
    io_output_write(`GPIO_RGPIO_OUT,32'habcd_abcd);
    io_output_read(`GPIO_RGPIO_OUT);

    $display("GPIO as output with aux_i");
    io_output_write(`GPIO_RGPIO_OE,32'hffff_ffff);
    io_output_read(`GPIO_RGPIO_OE);
    io_output_write(`GPIO_RGPIO_AUX,32'hffff_ffff);
    io_output_read(`GPIO_RGPIO_AUX);
    aux_i = 32'hdaff_daff;
    io_output_write(`GPIO_RGPIO_OUT,32'habcd_abcd);
    io_output_read(`GPIO_RGPIO_OUT);

    $display("GPIO as input with sysclk");
    io_output_write(`GPIO_RGPIO_OE,32'h0000_0000);
    io_output_read(`GPIO_RGPIO_OE);
    ctrl_write(`GPIO_RGPIO_CTRL,2'b00);
    ctrl_read(`GPIO_RGPIO_CTRL);
    io_output_write(`GPIO_RGPIO_INTE,32'h0000_0000);
    io_output_read(`GPIO_RGPIO_INTE);
    io_output_write(`GPIO_RGPIO_ECLK,32'h0000_0000);
    io_output_read(`GPIO_RGPIO_ECLK);
    io_input(`GPIO_RGPIO_IN,32'hfacd_facd);
    io_input_read(`GPIO_RGPIO_IN);

    $display("GPIO as input with ext_clk - posedge triggered");
    io_output_write(`GPIO_RGPIO_OE,32'h0000_0000);
    io_output_read(`GPIO_RGPIO_OE);
    ctrl_write(`GPIO_RGPIO_CTRL,2'b00);
    ctrl_read(`GPIO_RGPIO_CTRL);
    io_output_write(`GPIO_RGPIO_INTE,32'h0000_0000);
    io_output_read(`GPIO_RGPIO_INTE);
    io_output_write(`GPIO_RGPIO_ECLK,32'hffff_ffff);
    io_output_read(`GPIO_RGPIO_ECLK);
    io_output_write(`GPIO_RGPIO_NEC,32'h0000_0000);
    io_output_read(`GPIO_RGPIO_NEC);
    io_input(`GPIO_RGPIO_IN,32'hdeff_deff);
    io_input_read(`GPIO_RGPIO_IN);

    $display("GPIO as input with ext_clk - negedge triggered");
    io_output_write(`GPIO_RGPIO_OE,32'h0000_0000);
    io_output_read(`GPIO_RGPIO_OE);
    ctrl_write(`GPIO_RGPIO_CTRL,2'b00);
    ctrl_read(`GPIO_RGPIO_CTRL);
    io_output_write(`GPIO_RGPIO_INTE,32'h0000_0000);
    io_output_read(`GPIO_RGPIO_INTE);
    io_output_write(`GPIO_RGPIO_ECLK,32'hffff_ffff);
    io_output_read(`GPIO_RGPIO_ECLK);
    io_output_write(`GPIO_RGPIO_NEC,32'hffff_ffff);
    io_output_read(`GPIO_RGPIO_NEC);
    io_input(`GPIO_RGPIO_IN,32'hfabc_dabc);
    io_input_read(`GPIO_RGPIO_IN);

    $display("GPIO as bidirectional i/o");
    io_output_write(`GPIO_RGPIO_OE,32'hffff_0000);
    io_output_read(`GPIO_RGPIO_OE);
    io_output_write(`GPIO_RGPIO_AUX,32'h0000_0000);
    io_output_read(`GPIO_RGPIO_AUX);
    io_output_write(`GPIO_RGPIO_OUT,32'hcdcd_0000);
    io_output_read(`GPIO_RGPIO_OUT);
    ctrl_write(`GPIO_RGPIO_CTRL,2'b00);
    ctrl_read(`GPIO_RGPIO_CTRL);
    io_output_write(`GPIO_RGPIO_INTE,32'h0000_0000);
    io_output_read(`GPIO_RGPIO_INTE);
    io_output_write(`GPIO_RGPIO_ECLK,32'h0000_0000);
    io_output_read(`GPIO_RGPIO_ECLK);
    io_input(`GPIO_RGPIO_IN,32'hzzzz_afaf);
    io_input_read(`GPIO_RGPIO_IN);

    $display("GPIO as input in interrupt mode");
    io_output_write(`GPIO_RGPIO_OE,32'h0000_0000);
    io_output_read(`GPIO_RGPIO_OE);
    io_output_write(`GPIO_RGPIO_PTRIG,32'h0000_ffff);
    io_output_read(`GPIO_RGPIO_PTRIG);
    ctrl_write(`GPIO_RGPIO_CTRL,32'b0000_0001);
    ctrl_read(`GPIO_RGPIO_CTRL);
    io_output_write(`GPIO_RGPIO_INTE,32'h0000_ffff);
    io_output_read(`GPIO_RGPIO_INTE);
    io_output_write(`GPIO_RGPIO_INTS,32'h0000_0000);
    io_output_read(`GPIO_RGPIO_INTS);
    io_output_write(`GPIO_RGPIO_ECLK,32'h0000_0000);
    io_output_read(`GPIO_RGPIO_ECLK);
    io_input(`GPIO_RGPIO_IN,32'h0000_0000);
    io_input_read(`GPIO_RGPIO_IN);
    io_input(`GPIO_RGPIO_IN,32'h0000_ffff);
    io_input_read(`GPIO_RGPIO_IN);
    io_input_read(`GPIO_RGPIO_INTS);
    ctrl_read(`GPIO_RGPIO_CTRL);

    $display("Invalid address selection");
    io_output_write(32'h100,32'hfeac_feac);
    io_output_read(322'h100);

    #50 $finish;
end

initial
    $monitor("sysrst=%0b,gpio_we=%0b,gpio_addr=%0h,oen_padoen_o=%0h,gpio_dat_i=%0h,out_pad_o=%0h,in_pad_i=%0h,gpio_dat_o=%0h,gpio_inta_o=%0b,aux_i=%0h",sysrst,gpio_we,gpio_addr,oen_padoen_o,gpio_dat_i,out_pad_o,in_pad_i,gpio_dat_o,gpio_inta_o,aux_i);

endmodule
