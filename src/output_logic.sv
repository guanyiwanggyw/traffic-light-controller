module output_logic (
  input  logic q1, q2, q3,
  output logic r1, a1, g1,
  output logic r2, a2, g2
);

  assign r1 = q1;
  assign a1 = ~q1 & ~q3;
  assign g1 = ~q1 &  q3;
  assign r2 = q2;
  assign a2 = ~q2 &  q3;
  assign g2 = ~q2 & ~q3;

endmodule