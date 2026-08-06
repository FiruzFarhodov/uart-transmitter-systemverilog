typedef enum logic [1:0]{
  IDLE  = 2'b00,
  START = 2'b01,
  DATA  = 2'b10,
  STOP  = 2'b11
} states;

module UARTTransmitter(
  input logic clk,
  input logic rst_n,
  input logic [7:0] data,
  input logic [31:0] baud_period,
  input logic enable_data,
  output logic one_cycle,
  output logic [4:0] counter,
  output logic tx_line
);
  always_comb begin
    if(counter == baud_period)
    	one_cycle = 1;
    else
      one_cycle = 0;
  end
  
  bit [3:0] index;
  states current_state, next_state;
  bit next_tx_line;
  
  always_comb begin
    case(current_state)
  
      IDLE : begin
        if(enable_data) begin
          next_state    = START;
          next_tx_line = 0;
        end else begin
          next_state = IDLE;
        end
      end 
      
      START : begin
        if(one_cycle) begin
          next_state = DATA;
        end
      end
      
      DATA : begin
          if(one_cycle) begin
            next_tx_line = data[index];
            if(index == 4'd7) begin
            	next_state = STOP;
            end else begin 
            next_state = DATA;
            end
          end
      end
            
      STOP : begin
         next_tx_line = 1;
         next_state = IDLE;
      end
    endcase
  end

  always_ff @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
      $display("here");
      tx_line       <= 1;
      current_state <= IDLE;
      counter       <= 0;
      
    end else begin  
    current_state <= next_state;
    tx_line <= next_tx_line;
      
    // Counter Logic 
    if( current_state == DATA && one_cycle) begin
      index <= index + 1;
    end else if ( current_state != DATA) begin
      index <= 0;   
    end
      
      
    // index tracking
    if(counter == baud_period) begin
      counter   <= 0;
    end else  begin
      counter   <= counter + 1;
    end 
      
    end   
  end
endmodule
