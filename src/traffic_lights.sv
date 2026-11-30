module traffic_lights (
  input  logic clk,
  input  logic rst_n,
  input  logic j,
  output logic r1, a1, g1,     
  output logic r2, a2, g2
);

  logic d1, d2, d3;   // next state: next_state -> state_register
  logic q1, q2, q3;   // current state: state_register -> next_state, output_logic

  next_state_logic u_next (
    .j (j),
    .q1(q1), .q2(q2), .q3(q3),
    .d1(d1), .d2(d2), .d3(d3)
  );

  state_register u_reg (
    .clk  (clk),
    .rst_n(rst_n),
    .d1(d1), .d2(d2), .d3(d3),
    .q1(q1), .q2(q2), .q3(q3)
  );

  output_logic u_out (
    .q1(q1), .q2(q2), .q3(q3),
    .r1(r1), .a1(a1), .g1(g1),
    .r2(r2), .a2(a2), .g2(g2)
  );

endmodule