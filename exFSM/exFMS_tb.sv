`timescale 1ns/1ps

module exampleFSM_tb;

    logic clk;
    logic reset;
    logic in;

    logic out;

    exampleFSM dut(
        .clk(clk);
        .reset(reset);
        .x(in);
        .y(out);
    ); //wiring that connects ports to testbench

    initial begin //this will only happen once

        $dumpfile("dump.vcd");   //where output activity will be recorded
    	$dumpvars(0, exampleFSM_tb); 
        /* tells it what signals to record and from where. 0 means all signals 
        (within scope and in submodules)*/

        clk = 1; 
        /*clock needs to know where to start, i set to 1 so later there wont be race condition
        even though it starts positive it doesn't trigger bc it needs edge: transition from 0 -> 1*/
        reset <= 1; 
        #5
        /* use this instead of #10 to prevent race condition between reset and clk 
        if reset then clk, it will return to S0 then update to next state
        if clk then reset, it will update to next state then reset to S0
        unable to predict which state it will be after this */
        reset <= 0; 
        in <= 0;
        @(posedge clk); #1 //waits until next positive clk edge then wait another second, ensuring it happens not during clk change
        $display("T=%0t | Expected S0 | got=%b | out=%b", $time, dut.currentState, out);
        //reset and in will be set to 0 at the same time at t=10ns, then waits another 10ns before block ends
        
        in <= 1; #10; //S1
        $display("T=%0t | Expected S1 | got=%b | out=%b", $time, dut.currentState, out);
        //able to grab any internal state from the module instance ex.currentState

        in <= 1; #10; //S4
        $display("T=%0t | Expected S4 | got=%b | out=%b", $time, dut.currentState, out);

        in <= 1; #10; //S2
        $display("T=%0t | Expected S2 | got=%b | out=%b", $time, dut.currentState, out);

        in <= 0; #10; //S1
        $display("T=%0t | Expected S1 | got=%b | out=%b", $time, dut.currentState, out);

        in <= 1; #10; //S4
        $display("T=%0t | Expected S4 | got=%b | out=%b", $time, dut.currentState, out);

        in <= 0; #10; //S3
        $display("T=%0t | Expected S3 | got=%b | out=%b", $time, dut.currentState, out);
        //%0t removes white space and is the format for time (will display w/ units)
        $finish //this is so the code knows when to stop running
    end


    always begin
        clk <= 1; #5;
        clk <= 0; #5;
    end
    //tells clock to go HIGH, wait 5ns, go LOW, wait 5ns, repeat
endmodule



/* == OUTPUT == */
/*
T=11000 | Expected S0:000 | got=000 | out=1
T=21000 | Expected S1:001 | got=001 | out=0
T=31000 | Expected S4:100 | got=100 | out=0
T=41000 | Expected S2:010 | got=010 | out=1
T=51000 | Expected S1:001 | got=001 | out=0
T=61000 | Expected S4:100 | got=100 | out=0
T=71000 | Expected S3:011 | got=011 | out=1
*/