module div_frec (
    input wire clk,
    output reg clk2
);
reg [3:0] count;
always @(posedge clk)
    begin
        if(count==4'b0111)
            begin
                count<=4'b0000;
                clk2<=~clk2;
            end
        else
            begin
                count<=count+4'b0001;
            end
    end
endmodule