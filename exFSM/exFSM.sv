module exampleFSM(
    input logic clk, 
    input logic reset, 
    input logic x,
    output logic y);

    typedef enum logic [2:0] {S0, S1, S2, S3, S4} state;
    //created states S1-5, used 3 bits because 100 is the biggest we need
    //S1: 000, S2: 001, S3: 010, S4: 011, S5: 100

    state currentState, nextState; //setting variables of type state
    //will hold present and next state

    always_ff @(posedge clk)
        if(reset)
            currentState <= S0;
        else begin
            currentState <= nextState;
        end
        //technically begin and end are not needed for if else when only one statement
    //is synchronous, as in it happens with in "sync" with the clock

    always_comb begin
        case(currentState)
            S0: if(x) nextState = S1;
                else nextState = S2;
            S1: if(x) nextState = S4;
                else nextState = S1;
            S2: if(x) nextState = S2;
                else nextState = S1;
            S3: if(x) nextState = S4;
                else nextState = S1;
            S4: if(x) nextState = S2;
                else nextState = S3;
            default: nextState = S0;
        endcase

        assign y = (currentState == S0 | currentState == S2 | currentState == S3);
        //this is saying output is 1 if the states are any of these, if not its 0
    end
endmodule