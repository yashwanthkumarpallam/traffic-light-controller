 `timescale 1ns/1ps

module tb_traffic_light;
    reg clk = 0;
    reg reset = 1;
    wire [1:0] NS_light, EW_light;

    traffic_light_controller dut (
        .clk(clk),
        .reset(reset),
        .NS_light(NS_light),
        .EW_light(EW_light)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("traffic.vcd");
        $dumpvars(0, tb_traffic_light);
        #12 reset = 0;
        #100 $finish;
    end

    initial
        $monitor("Time=%0t NS=%b EW=%b",
                 $time, NS_light, EW_light);
endmodule