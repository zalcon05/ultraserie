/*
 * Copyright (c) 2024 Juan Sifuentes Mijares
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_DISTANCIAV (
    input wire CLK,
    input wire RST,
    input wire ECO,
    //output wire [7:0] LEDS,  // Monitor
    output wire TXD,
    output wire TRG
);

    // Señales internas
    wire [9:0] ULTRASAL;
    wire [3:0] BCDDIG0;
    wire [3:0] BCDDIG1;
    wire [3:0] BCDDIG2;

    // Instancia del módulo ULTRAS
    ULTRAS A1 (
        .CLK  (CLK),
        .RST  (RST),
        .E    (ECO),
        .TG   (TRG),
        .DOUT (ULTRASAL)
    );

    // Instancia del módulo ABINBCD
    ABINBCD A2 (
        .clk  (CLK),
        .rst  (RST),
        .ent  (ULTRASAL[7:0]),
        .dig0 (BCDDIG0),
        .dig1 (BCDDIG1),
        .dig2 (BCDDIG2)
    );

    // Instancia del módulo MGTSERIE
    MGTSERIE A3 (
        .CLK  (CLK),
        .RST  (RST),
        .dig0 (BCDDIG0),
        .dig1 (BCDDIG1),
        .dig2 (BCDDIG2),
        .TXD  (TXD)
    );

    // Salida para monitoreo mediante LEDs
    //assign LEDS = ULTRASAL[7:0];

endmodule
