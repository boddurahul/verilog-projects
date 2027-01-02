// Code your design here

module vending(input clk,rst,c5,c10, output reg dispense);

    reg [1:0] state,n_state;

    parameter S0 = 0,
              S5 = 1,
              S10 = 2,
              S15 = 3;
    always @(*)
    begin
        case(state)

            S0:
            begin
                if(c5)
                    n_state = S5;
                else if(c10)
                    n_state = S10;
                else
                    n_state = S0;
            end

            S5:
            begin
                if(c5)
                    n_state = S10;
                else if(c10)
                    n_state = S15;
                else
                    n_state = S5;
            end

            S10:
            begin
                if(c5)
                    n_state = S15;
                else if(c10)
                    n_state = S0;
                else
                    n_state = S10;
            end

            S15:
                n_state = S0;

            default:
                n_state = S0;

        endcase
    end

  always @(posedge clk , rst)
    begin
        if(rst)
            state <= S0;
        else
            state <= n_state;
    end

  always @(*)
    begin
        dispense = 0;

        if(state == S15)
            dispense = 1;
    end

endmodule
