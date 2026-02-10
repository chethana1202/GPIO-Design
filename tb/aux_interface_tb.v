module aux_interface_tb();

reg sysclk,sysrst;
reg [31:0] aux_in;
wire [31:0] aux_i;

aux_interface DUT(.sysclk(sysclk),.sysrst(sysrst),.aux_in(aux_in),.aux_i(aux_i));

initial
begin
    sysclk=1'b0;
    forever #5 sysclk=~sysclk;
end

task initialize();
    begin
        sysrst=1'b0;
        aux_in=32'h0;
    end
endtask

task stimulus(input [31:0] m);
    begin
        sysrst=1'b1;
        @(negedge sysclk);
        aux_in=m;
    end
endtask

initial
begin
    initialize();
    #10;
    stimulus(10);
    stimulus(20);
    stimulus(30);
    #50 $finish;
end

initial
    $monitor("sysrst=%0b,aux_in=%0d,aux_i=%0d,time=%0t",sysrst,aux_in,aux_i,$time);

endmodule
