module tb;
  logic clk;
  logic rst_n;
  logic [7:0] data;
  logic [31:0] baud_period;
  logic enable_data;
  logic one_cycle;
  logic [4:0] counter;
  logic tx_line;
  
  UARTTransmitter inst1(
    .clk(clk),
    .rst_n(rst_n),
    .data(data),
    .baud_period(baud_period),
    .enable_data(enable_data),
    .one_cycle(one_cycle),
    .counter(counter),
    .tx_line(tx_line)
  );
    
  always #1 clk = ~clk;
  
  	// stop when done transmitting
    always @(posedge clk) begin
      if(inst1.current_state.name() == "STOP") begin
        $display("Transmission Complete!");
        $finish;
      end
  end
  
  initial begin
    $monitor("Time: %d | State: %s | Enable: %d |  One Cycle: %d | Counter: %d | tx_line: %d", $time, inst1.current_state, enable_data, one_cycle, counter, tx_line);
    
    clk   		= 0;
    rst_n 		= 1;
    data  		= 8'b01101010;
    baud_period = 32'd9;
    #1
    rst_n = 0;
    #2
	rst_n 		= 1;
  	enable_data = 1;
 
    #200
  	$finish;
  end
endmodule


/*
Compiler version X-2025.06-SP1_Full64; Runtime version X-2025.06-SP1_Full64;  Aug  6 19:26 2026
Time:                    0 | State:  | Enable: x |  One Cycle: 0 | Counter:  x | tx_line: x
here
Time:                    1 | State: IDLE | Enable: x |  One Cycle: 0 | Counter:  0 | tx_line: 1
Time:                    3 | State: START | Enable: 1 |  One Cycle: 0 | Counter:  1 | tx_line: 0
Time:                    5 | State: START | Enable: 1 |  One Cycle: 0 | Counter:  2 | tx_line: 0
Time:                    7 | State: START | Enable: 1 |  One Cycle: 0 | Counter:  3 | tx_line: 0
Time:                    9 | State: START | Enable: 1 |  One Cycle: 0 | Counter:  4 | tx_line: 0
Time:                   11 | State: START | Enable: 1 |  One Cycle: 0 | Counter:  5 | tx_line: 0
Time:                   13 | State: START | Enable: 1 |  One Cycle: 0 | Counter:  6 | tx_line: 0
Time:                   15 | State: START | Enable: 1 |  One Cycle: 0 | Counter:  7 | tx_line: 0
Time:                   17 | State: START | Enable: 1 |  One Cycle: 0 | Counter:  8 | tx_line: 0
Time:                   19 | State: START | Enable: 1 |  One Cycle: 1 | Counter:  9 | tx_line: 0
Time:                   21 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  0 | tx_line: 0
Time:                   23 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  1 | tx_line: 0
Time:                   25 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  2 | tx_line: 0
Time:                   27 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  3 | tx_line: 0
Time:                   29 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  4 | tx_line: 0
Time:                   31 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  5 | tx_line: 0
Time:                   33 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  6 | tx_line: 0
Time:                   35 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  7 | tx_line: 0
Time:                   37 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  8 | tx_line: 0
Time:                   39 | State: DATA | Enable: 1 |  One Cycle: 1 | Counter:  9 | tx_line: 0
Time:                   41 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  0 | tx_line: 0
Time:                   43 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  1 | tx_line: 1
Time:                   45 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  2 | tx_line: 1
Time:                   47 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  3 | tx_line: 1
Time:                   49 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  4 | tx_line: 1
Time:                   51 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  5 | tx_line: 1
Time:                   53 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  6 | tx_line: 1
Time:                   55 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  7 | tx_line: 1
Time:                   57 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  8 | tx_line: 1
Time:                   59 | State: DATA | Enable: 1 |  One Cycle: 1 | Counter:  9 | tx_line: 1
Time:                   61 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  0 | tx_line: 1
Time:                   63 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  1 | tx_line: 0
Time:                   65 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  2 | tx_line: 0
Time:                   67 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  3 | tx_line: 0
Time:                   69 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  4 | tx_line: 0
Time:                   71 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  5 | tx_line: 0
Time:                   73 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  6 | tx_line: 0
Time:                   75 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  7 | tx_line: 0
Time:                   77 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  8 | tx_line: 0
Time:                   79 | State: DATA | Enable: 1 |  One Cycle: 1 | Counter:  9 | tx_line: 0
Time:                   81 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  0 | tx_line: 0
Time:                   83 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  1 | tx_line: 1
Time:                   85 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  2 | tx_line: 1
Time:                   87 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  3 | tx_line: 1
Time:                   89 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  4 | tx_line: 1
Time:                   91 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  5 | tx_line: 1
Time:                   93 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  6 | tx_line: 1
Time:                   95 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  7 | tx_line: 1
Time:                   97 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  8 | tx_line: 1
Time:                   99 | State: DATA | Enable: 1 |  One Cycle: 1 | Counter:  9 | tx_line: 1
Time:                  101 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  0 | tx_line: 1
Time:                  103 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  1 | tx_line: 0
Time:                  105 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  2 | tx_line: 0
Time:                  107 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  3 | tx_line: 0
Time:                  109 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  4 | tx_line: 0
Time:                  111 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  5 | tx_line: 0
Time:                  113 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  6 | tx_line: 0
Time:                  115 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  7 | tx_line: 0
Time:                  117 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  8 | tx_line: 0
Time:                  119 | State: DATA | Enable: 1 |  One Cycle: 1 | Counter:  9 | tx_line: 0
Time:                  121 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  0 | tx_line: 0
Time:                  123 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  1 | tx_line: 1
Time:                  125 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  2 | tx_line: 1
Time:                  127 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  3 | tx_line: 1
Time:                  129 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  4 | tx_line: 1
Time:                  131 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  5 | tx_line: 1
Time:                  133 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  6 | tx_line: 1
Time:                  135 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  7 | tx_line: 1
Time:                  137 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  8 | tx_line: 1
Time:                  139 | State: DATA | Enable: 1 |  One Cycle: 1 | Counter:  9 | tx_line: 1
Time:                  141 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  0 | tx_line: 1
Time:                  143 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  1 | tx_line: 1
Time:                  145 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  2 | tx_line: 1
Time:                  147 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  3 | tx_line: 1
Time:                  149 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  4 | tx_line: 1
Time:                  151 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  5 | tx_line: 1
Time:                  153 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  6 | tx_line: 1
Time:                  155 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  7 | tx_line: 1
Time:                  157 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  8 | tx_line: 1
Time:                  159 | State: DATA | Enable: 1 |  One Cycle: 1 | Counter:  9 | tx_line: 1
Time:                  161 | State: DATA | Enable: 1 |  One Cycle: 0 | Counter:  0 | tx_line: 1
Time:                  163 | State: STOP | Enable: 1 |  One Cycle: 0 | Counter:  1 | tx_line: 0
Transmission Complete!
*/
