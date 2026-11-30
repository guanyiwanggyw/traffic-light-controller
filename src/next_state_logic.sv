module next_state_logic (
  input  logic j,              // control input
  input  logic q1, q2, q3,     // current state
  output logic d1, d2, d3      // next state
);

  always_comb begin
    // "Busy" junction
    if (j) begin
      case ({q1, q2, q3})
        3'b100: {d1, d2, d3} = 3'b101;
        3'b101: {d1, d2, d3} = 3'b011;
        3'b111: {d1, d2, d3} = 3'b011;
        3'b011: {d1, d2, d3} = 3'b010;
        3'b010: {d1, d2, d3} = 3'b100;
        3'b110: {d1, d2, d3} = 3'b100;
        3'b000: {d1, d2, d3} = 3'b101;
        3'b001: {d1, d2, d3} = 3'b011;
        default: {d1, d2, d3} = 3'b000;
      endcase
    end else begin
      // "Quiet" junction#
      case ({q1, q2, q3})
        3'b100: {d1, d2, d3} = 3'b101;
        3'b101: {d1, d2, d3} = 3'b111;
        3'b111: {d1, d2, d3} = 3'b011;
        3'b011: {d1, d2, d3} = 3'b010;
        3'b010: {d1, d2, d3} = 3'b110;
        3'b110: {d1, d2, d3} = 3'b100;
        3'b000: {d1, d2, d3} = 3'b111;
        3'b001: {d1, d2, d3} = 3'b111;
      endcase
    end
  end

endmodule