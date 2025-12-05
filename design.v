module Hemodynamic_FSM (
    input clk, rst,
    input HR_rendah, HR_tinggi, SBP_rendah, SBP_tinggi,
    input SpO2_rendah, RR_abnormal, Laktat_tinggi,
    input Suhu_tinggi, Suhu_rendah,
    output reg [3:0] current_state
);
    // Definisi State sesuai Step 5
    parameter NORMAL=0, BRADIKARDIA=1, TAKIKARDIA=2, HIPOTENSI=3,
              HIPERTENSI=4, KRISIS_HIPER=5, HIPOKSIA=6, DISTRES_PERN=7,
              HIPERLAKTATEMIA=8, HIPERTERMIA=9, HIPOTERMIA=10;

    always @(posedge clk or posedge rst) begin
        if (rst) current_state <= NORMAL;
        else begin
            case (current_state)
                NORMAL: begin
                    if (HR_rendah) current_state <= BRADIKARDIA;
                    else if (HR_tinggi) current_state <= TAKIKARDIA;
                    else if (SBP_rendah) current_state <= HIPOTENSI;
                    else if (SBP_tinggi) current_state <= HIPERTENSI;
                    else if (SpO2_rendah) current_state <= HIPOKSIA;
                    else if (RR_abnormal) current_state <= DISTRES_PERN;
                    else if (Laktat_tinggi) current_state <= HIPERLAKTATEMIA;
                    else if (Suhu_tinggi) current_state <= HIPERTERMIA;
                    else if (Suhu_rendah) current_state <= HIPOTERMIA;
                    else current_state <= NORMAL;
                end
                default: begin
                    if (!HR_rendah && !HR_tinggi && !SBP_rendah && !SBP_tinggi && 
                        !SpO2_rendah && !RR_abnormal && !Laktat_tinggi && 
                        !Suhu_tinggi && !Suhu_rendah) 
                        current_state <= NORMAL;
                end
            endcase
        end
    end
endmodule