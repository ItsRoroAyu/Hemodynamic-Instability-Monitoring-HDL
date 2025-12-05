`timescale 1ns / 1ps
module tb_Hemodynamic;
    reg clk, rst;
    reg HR_rendah, HR_tinggi, SBP_rendah, SBP_tinggi;
    reg SpO2_rendah, RR_abnormal, Laktat_tinggi, Suhu_tinggi, Suhu_rendah;
    wire [3:0] current_state;

    Hemodynamic_FSM uut (
        .clk(clk), .rst(rst),
        .HR_rendah(HR_rendah), .HR_tinggi(HR_tinggi),
        .SBP_rendah(SBP_rendah), .SBP_tinggi(SBP_tinggi),
        .SpO2_rendah(SpO2_rendah), .RR_abnormal(RR_abnormal),
        .Laktat_tinggi(Laktat_tinggi), .Suhu_tinggi(Suhu_tinggi), .Suhu_rendah(Suhu_rendah),
        .current_state(current_state)
    );

    always #5 clk = ~clk; // Detak jam

    initial begin
        // Persiapan Gelombang untuk GTKWave
        $dumpfile("gelombang.vcd");
        $dumpvars(0, tb_Hemodynamic);

        // Inisialisasi
        clk = 0; rst = 1;
        HR_rendah=0; HR_tinggi=0; SBP_rendah=0; SBP_tinggi=0;
        SpO2_rendah=0; RR_abnormal=0; Laktat_tinggi=0; Suhu_tinggi=0; Suhu_rendah=0;

        #10 rst = 0; // Mulai simulasi
        
        // Skenario 1: Pasien Normal
        #20 $display("Time: %0t | State: %d (Normal)", $time, current_state);

        // Skenario 2: Terdeteksi Hipoksia (SpO2 Rendah)
        #20 SpO2_rendah = 1;
        #10 $display("Time: %0t | State: %d (Harus 6/Hipoksia)", $time, current_state);

        // Skenario 3: Pasien Sembuh
        #50 SpO2_rendah = 0;
        #20 $display("Time: %0t | State: %d (Harus 0/Normal)", $time, current_state);

        #50 $finish;
    end
endmodule