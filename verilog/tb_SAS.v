`timescale 1ns/1ps

module tb_SAS;

    reg clk;
    reg rst;

    reg [3:0] sw_code1;
    reg [3:0] sw_code2;

    reg start1;
    reg start2;
    reg close1;
    reg close2;

    reg end_open1;
    reg end_closed1;
    reg end_open2;
    reg end_closed2;

    wire led1;
    wire led2;

    // Instantiate DUT
    tp33 dut (
        .clk(clk),
        .rst(rst),
        .sw_code1(sw_code1),
        .sw_code2(sw_code2),
        .start1(start1),
        .start2(start2),
        .close1(close1),
        .close2(close2),
        .end_open1(end_open1),
        .end_closed1(end_closed1),
        .end_open2(end_open2),
        .end_closed2(end_closed2),
        .led1(led1),
        .led2(led2)
    );


    always #10 clk = ~clk;


    initial begin

	 $dumpfile("testbench.vcd");
        $dumpvars(0, tb_tp33);


        clk = 0;
        rst = 0;

        sw_code1 = 4'b0000;
        sw_code2 = 4'b0000;

        start1 = 0;
        start2 = 0;
        close1 = 0;
        close2 = 0;

        end_open1 = 0;
        end_closed1 = 1; 
		  
        end_open2 = 0;
        end_closed2 = 1;


		  
		  
        $display("Applying reset...");
        #50;  
        rst = 1;
        #50;
        rst = 0;  
        #50;

        
		  
		  
        $display("Test: Wrong code - door1 should NOT open");
        sw_code1 = 4'b1111;
        start1 = 1; #20; start1 = 0;

        #200;

        
		  
		  
        $display("Test: Correct code - door1 opening");
        sw_code1 = 4'b1010;   
		  
        start1 = 1; #20; start1 = 0;

        
		  
        #500;
        end_open1 = 1; end_closed1 = 0;

        #100;

		  
		  
		  
        $display("Test: Closing door1");
        close1 = 1; #20; close1 = 0;

        #500;
        end_open1 = 0;
        end_closed1 = 1;

        #100;

        
		  
		  
        $display("Test: Mutual exclusion");
        sw_code1 = 4'b1010;
        start1 = 1; #20; start1 = 0;

        #200;
        end_open1 = 1; end_closed1 = 0;

        #100;

        
		  
        sw_code2 = 4'b0101;
        start2 = 1; #20; start2 = 0;

        #300;

       
		 
        close1 = 1; #20; close1 = 0;

        #300;
        end_open1 = 0;
        end_closed1 = 1;

        #200;


        $display("Door2 should open now");
        start2 = 1; #20; start2 = 0;
        #300;
        end_open2 = 1; end_closed2 = 0;

        #200;

        $display("Simulation finished.");
        $finish;
    end

endmodule
