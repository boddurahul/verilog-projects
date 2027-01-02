module traffic_light(input clk,rst, output reg red,yellow,green);
    reg [1:0] state;
    reg [6:0] count;

    parameter RED = 0,
              YELLOW = 1,
              GREEN = 2;

    always @(posedge clk)
    begin
        if(rst)
        begin
            state <= RED;
            count <= 60;
        end
        else
        begin
            case(state)
                RED:
                begin
                    if(count == 0)
                    begin
                        state <= YELLOW;
                        count <= 5;
                    end
                    else
                        count <= count - 1;
                end
                YELLOW:
                begin
                    if(count == 0)
                    begin
                        state <= GREEN;
                        count <= 60;
                    end
                    else
                        count <= count - 1;
                end
                GREEN:
                begin
                    if(count == 0)
                    begin
                        state <= RED;
                        count <= 60;
                    end
                    else
                        count <= count - 1;
                end
                default:
                begin
                    state <= RED;
                    count <= 60;
                end
            endcase
        end
    end
    always @(*)
    begin
        red = 0;
        yellow = 0;
        green = 0;

        case(state)
            RED: red = 1;
            YELLOW: yellow = 1;
            GREEN: green = 1;
        endcase
    end
endmodule
