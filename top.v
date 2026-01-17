module top (
    input  wire scl,
    inout  wire sda,
    output reg  led0,
    output reg  led1,
    output reg  led2,
    output reg  led3,
    output reg  led4,
    output reg  led5,
    output reg  led6,
    output reg  led7
);

    wire osc_clk;

    OSCH #(
        .NOM_FREQ("3.69")
    ) osch_inst (
        .STDBY(1'b0),
        .OSC(osc_clk),
        .SEDSTDBY()
    );
	
	efbi2c efb_inst (
        // Wishbone clock (MANDATORY)
        .wb_clk_i(osc_clk),
        .wb_rst_i(1'b0),

        // Wishbone interface (unused, but must exist)
        .wb_stb_i(1'b0),
		.wb_cyc_i(1'b0),
		.wb_we_i(1'b0),
		.wb_adr_i(8'b0),
        .wb_dat_i(8'b0),

        // Outputs (unused)
        .wb_ack_o(),
        .wb_dat_o(),
		.i2c1_irqo(),

        // I2C pins
        .i2c1_scl(scl),
        .i2c1_sda(sda)

        // SPI / Timer / UART ports can be left unconnected
    );
	
    reg [24:0] cnt = 25'd0;

    always @(posedge osc_clk)
        cnt <= cnt + 1'b1;

    wire [2:0] idx = cnt[23:21];

    always @(*) begin
        {led7,led6,led5,led4,led3,led2,led1,led0} =
            ~(8'b00000001 << idx);
    end

endmodule
