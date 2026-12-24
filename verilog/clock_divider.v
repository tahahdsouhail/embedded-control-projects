module clock_divider (
    input wire clk,        
    input wire reset,      
    output reg clk_out     
);


parameter DIVIDER_VALUE = 25_000_000;
reg [24:0] counter=0;

always @(posedge clk or negedge reset) begin
    if (!reset) begin
        counter <= 0;
        clk_out <= 0;
    end else begin
        if (counter == DIVIDER_VALUE - 1) begin
            counter <= 0;
            clk_out <= ~clk_out;
        end else begin
            counter <= counter + 1;
        end
    end
end
endmodule


