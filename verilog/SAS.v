



module SAS #(
    parameter [3:0] CODE1 = 4'b1010,  
    parameter [3:0] CODE2 = 4'b0101   
)(
    input  wire        clk,
    input  wire        rst,          
    input  wire [3:0]  sw_code1,
    input  wire [3:0]  sw_code2,

    input  wire        start1,       
    input  wire        start2,       
    input  wire        close1,       
    input  wire        close2,      
	 
    input  wire        end_open1,    
    input  wire        end_closed1,  
    input  wire        end_open2,
    input  wire        end_closed2,

    output reg         led1,
    output reg         led2
);


    localparam [1:0] S_CLOSED  = 2'd0;
    localparam [1:0] S_OPENING = 2'd1;
    localparam [1:0] S_OPEN    = 2'd2;
    localparam [1:0] S_CLOSING = 2'd3;

    reg [1:0] state1, next1;
    reg [1:0] state2, next2;
    wire clk_slow;


    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            state1 <= S_CLOSED;
            state2 <= S_CLOSED;
        end else begin
            state1 <= next1;
            state2 <= next2;
        end
    end


    always @(*) begin
        next1 = state1;
        case (state1)
            S_CLOSED: begin
                if (start1 && (sw_code1 == CODE1) && (state2 == S_CLOSED))
                    next1 = S_OPENING;
                else
                    next1 = S_CLOSED;
            end

            S_OPENING: begin
                if (end_open1)
                    next1 = S_OPEN;
                else
                    next1 = S_OPENING;
            end

            S_OPEN: begin
                if (close1)
                    next1 = S_CLOSING;
                else
                    next1 = S_OPEN;
            end

            S_CLOSING: begin
                if (end_closed1)
                    next1 = S_CLOSED;
                else
                    next1 = S_CLOSING;
            end

            default: next1 = S_CLOSED;
        endcase
    end


    always @(*) begin
        next2 = state2;
        case (state2)
            S_CLOSED: begin
                if (start2 && (sw_code2 == CODE2) && (state1 == S_CLOSED))
                    next2 = S_OPENING;
                else
                    next2 = S_CLOSED;
            end

            S_OPENING: begin
                if (end_open2)
                    next2 = S_OPEN;
                else
                    next2 = S_OPENING;
            end

            S_OPEN: begin
                if (close2)
                    next2 = S_CLOSING;
                else
                    next2 = S_OPEN;
            end

            S_CLOSING: begin
                if (end_closed2)
                    next2 = S_CLOSED;
                else
                    next2 = S_CLOSING;
            end

            default: next2 = S_CLOSED;
        endcase
    end


    clock_divider #(.DIVIDER_VALUE(25_000_000))
    DIV(
        .clk(clk),
        .reset(rst),
        .clk_out(clk_slow)
    );

   
	
	
	
	
	 
    reg clk_slow_r;
    reg blink1;
    reg blink2;

    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            clk_slow_r <= 1'b0;
            blink1     <= 1'b0;
            blink2     <= 1'b0;
        end else begin

		  if (clk_slow && !clk_slow_r) begin
                blink1 <= ~blink1;
                blink2 <= ~blink2;
            end

            clk_slow_r <= clk_slow;
        end
    end


    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            led1 <= 1'b0;
        end else begin
            case (state1)
                S_OPENING:  led1 <= blink1;
                S_OPEN:     led1 <= 1'b1;
                S_CLOSING:  led1 <= blink1;
                S_CLOSED:   led1 <= 1'b0;
                default:    led1 <= 1'b0;
            endcase
        end
    end

    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            led2 <= 1'b0;
        end else begin
            case (state2)
                S_OPENING:  led2 <= blink2;
                S_OPEN:     led2 <= 1'b1;
                S_CLOSING:  led2 <= blink2;
                S_CLOSED:   led2 <= 1'b0;
                default:    led2 <= 1'b0;
            endcase
        end
    end

endmodule
