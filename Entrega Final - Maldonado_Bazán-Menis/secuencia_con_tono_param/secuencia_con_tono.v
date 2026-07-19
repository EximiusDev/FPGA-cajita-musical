module secuencia_con_tono #(
    parameter N = 6000000
    )(
    input wire clk,
    // input clk,
    output reg clk3,
    output reg [2:0] bus_salida // salida 3 de leds
);
reg [23:0] count_t;
reg [4:0] secuencia;
reg [15:0] nota; // como se dividio x 2 en realidad usa 15 bits (ponemos 16 porque asi quedo)
reg [15:0] count_n;
/*
Falta una variable secuencia que cuente de 1 a 25 (25 estados o notas), donde cada estado o nota dura un seg:
C   C   D   C   F   E
C   C   D   C   G   F
C   C   +C  A   F   E   D
A#  A#  A   F   G   F
*/

initial begin
    //bus_salida <= 0;
    bus_salida <= 3'b000;
    count_t <= 0;
    //count_t<=25'b0000000000000000000000000;
    //count_t<=25'b0 0000 0000 0000 0000 0000 0000;
    clk3 <= 0;
    secuencia <= 0;
    //nota<=16'b0000 0000 0000 0000;

    count_n <= 0; 
    nota <= 16'b0000000000000000;
end
always @(posedge clk) // always @( clk)
    begin
        if(count_t ==  N)
        //if(count_t==24'd6000000) //PRUEBA TESTBENCH
        //if(count_t==24'd12000000) //1 segundo = 12000000
            begin
                count_t <= 0; //count_t<=24'b000000000000000000000000;
                
                //clk3<=~clk3;
                count_n <= 0;

                //bus_salida <= 3'b111;
                
                if (secuencia >= 5'd24) secuencia <= 0;
                else 
                secuencia <= secuencia + 1;
            end
        else
            begin
                count_t <= count_t + 1;
                //count_t <= count_t + 25'b0000000000000000000000001;
            end

        case (secuencia)
                5'b00000 : bus_salida <= 3'b001;
                5'b00001 : bus_salida <= 3'b001;
                5'b00010 : bus_salida <= 3'b010;
                5'b00011 : bus_salida <= 3'b001;
                5'd4 : bus_salida <= 3'b100;
                5'd5 : bus_salida <= 3'd3;
                5'd6 : bus_salida <= 3'd1;
                5'd7 : bus_salida <= 3'd1;
                5'd8 : bus_salida <= 3'd2;
                5'd9 : bus_salida <= 3'd1;
                5'd10 : bus_salida <= 3'd5;
                5'd11 : bus_salida <= 3'd4;
                5'd12 : bus_salida <= 3'd1;
                5'd13 : bus_salida <= 3'd1;
                5'd14 : bus_salida <= 3'd0;
                5'd15 : bus_salida <= 3'd6;
                5'd16 : bus_salida <= 3'd4;
                5'd17 : bus_salida <= 3'd3;
                5'd18 : bus_salida <= 3'd2;
                5'd19 : bus_salida <= 3'd7;
                5'd20 : bus_salida <= 3'd7;
                5'd21 : bus_salida <= 3'd6;
                5'd22 : bus_salida <= 3'd4;
                5'd23 : bus_salida <= 3'd5;
                5'd24 : bus_salida <= 3'd4;
                
                5'd25 : bus_salida <= 3'd1;
        endcase
        case (bus_salida)      //123456789012345
        //3'd0 : clk3<=~clk3;
        //3'd0 : nota <= 16'd0;
                3'd0 : nota <= 16'b101100110010101;
                //3'd0 : nota <= 16'b010110011001010;
                3'd1 : nota <= 16'b101100110010101;
                3'd2 : nota <= 16'b100111111001111;
                3'd3 : nota <= 16'b100011100011010;
                3'd4 : nota <= 16'b100001100011100;
                3'd5 : nota <= 16'b011101111001010;
                3'd6 : nota <= 16'b011010101000100;
                3'd7 : nota <= 16'b011001001000111;
                
        endcase

        if(count_n >= nota)
            begin
                    count_n <= 0;
                    clk3<=~clk3;
            end
        else
        begin
            count_n <= count_n + 1;
        end
        
    end
    
endmodule

/*
C   C   D   C   F   E
C   C   D   C   G   F
C   C   +C  A   F   E   D
A#  A#  A   F   G   F

Codificacion en 3 bits (0 al 7)

Las Notas estan divididas por 2 (se le saca el ultimo bit)

22933	010110011001010    	+C	0
45866	101100110010101		C	1
40863	100111111001111		D	2
36404	100011100011010		E	3
34361	100001100011100		F	4
30612	011101111001010   	G	5
27272	011010101000100   	A	6
24297	010111101110100    	B	x
25742	011001001000111    	A#	7

Condicional con las Notas divididas

//if(nota==16'b10110011001010)//+C
        if(nota==16'b101100110010101)//C
        //if(nota==16'b100111111001111)//D
        //if(nota==16'b100011100011010)//E
        //if(nota==16'b100001100011100)//F
        //if(nota==16'b011101111001010)//G
        //if(nota==16'b011010101000100)//A
        //if(nota==16'b010111101110100)//B
        //if(nota==16'b011001001000111)//A#
*/

