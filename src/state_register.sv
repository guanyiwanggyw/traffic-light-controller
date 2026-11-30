module state_register (
  input  logic clk,           // clock
  input  logic rst_n,         // active-low reset
  input  logic d1, d2, d3,    // next state (from next_state)
  output logic q1, q2, q3     // current state (to next_state)
);

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n)
      {q1, q2, q3} <= 3'b100;          // start state
    else
      {q1, q2, q3} <= {d1, d2, d3};    // copy d into q on each clock edge
  end

endmodule