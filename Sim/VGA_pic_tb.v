`timescale 1ns / 1ns

module VGA_pic_tb();

    reg vga_clk;
    reg sys_rst_n;
    reg key_press;
    reg [9:0] pix_x;
    reg [9:0] pix_y;
    wire [15:0] pix_data;

    VGA_pic dut (
        .vga_clk(vga_clk),
        .sys_rst_n(sys_rst_n),
        .key_press(key_press),
        .pix_x(pix_x),
        .pix_y(pix_y),
        .pix_data(pix_data)
    );

    initial begin
        vga_clk = 0;
        forever #5 vga_clk = ~vga_clk;
    end

    initial begin
        $dumpfile("VGA_pic_tb.vcd");
        $dumpvars(0, VGA_pic_tb);
    end

    initial begin
        sys_rst_n = 0;
        key_press = 0;
        pix_x = 0;
        pix_y = 0;
        #20;
        sys_rst_n = 1; //reset -- bar
        #20;
       
        pix_x = 10'd50; pix_y = 10'd100; #10; // bar red (F800)
        pix_x = 10'd200; pix_y = 10'd100; #10; // bar green (B7E0)
       
        key_press = 1; #10; key_press = 0; //  bar -> MUST
        pix_x = 10'd100; pix_y = 10'd208; #20; // M blue(001F)
        pix_x = 10'd99; pix_y = 10'd207; #20; // M yellow (FFE0)
        
        
        key_press = 1; #10; key_press = 0;  // MUST -> END
        pix_x = 10'd200; pix_y = 10'd208; #20; // E white (FFFF)
        pix_x = 10'd187; pix_y = 10'd207; #20; // E red (F800)
        
    
        key_press = 1; #10; key_press = 0; // END -> bar
        pix_x = 10'd50; pix_y = 10'd100; #20; // bar red (F800)
        
        $finish;
    end

endmodule