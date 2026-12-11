# File saved with Nlview 7.8.0 2024-04-26 e1825d835c VDI=44 GEI=38 GUI=JA:21.0 threadsafe
# 
# non-default properties - (restore without -noprops)
property -colorscheme classic
property attrcolor #000000
property attrfontsize 8
property autobundle 1
property backgroundcolor #ffffff
property boxcolor0 #000000
property boxcolor1 #000000
property boxcolor2 #000000
property boxinstcolor #000000
property boxpincolor #000000
property buscolor #008000
property closeenough 5
property createnetattrdsp 2048
property decorate 1
property elidetext 40
property fillcolor1 #ffffcc
property fillcolor2 #dfebf8
property fillcolor3 #f0f0f0
property gatecellname 2
property instattrmax 30
property instdrag 15
property instorder 1
property marksize 12
property maxfontsize 15
property maxzoom 6.25
property netcolor #19b400
property objecthighlight0 #ff00ff
property objecthighlight1 #ffff00
property objecthighlight2 #00ff00
property objecthighlight3 #0095ff
property objecthighlight4 #8000ff
property objecthighlight5 #ffc800
property objecthighlight7 #00ffff
property objecthighlight8 #ff00ff
property objecthighlight9 #ccccff
property objecthighlight10 #0ead00
property objecthighlight11 #cefc00
property objecthighlight12 #9e2dbe
property objecthighlight13 #ba6a29
property objecthighlight14 #fc0188
property objecthighlight15 #02f990
property objecthighlight16 #f1b0fb
property objecthighlight17 #fec004
property objecthighlight18 #149bff
property objecthighlight19 #0000ff
property overlaycolor #19b400
property pbuscolor #000000
property pbusnamecolor #000000
property pinattrmax 20
property pinorder 2
property pinpermute 0
property portcolor #000000
property portnamecolor #000000
property ripindexfontsize 4
property rippercolor #000000
property rubberbandcolor #000000
property rubberbandfontsize 15
property selectattr 0
property selectionappearance 2
property selectioncolor #0000ff
property sheetheight 44
property sheetwidth 68
property showmarks 1
property shownetname 0
property showpagenumbers 1
property showripindex 1
property timelimit 1
#
module new risc_cpu work:risc_cpu:NOFILE -nosplit
load symbol alu_control work:alu_control:NOFILE HIERBOX pinBus alu_op output.right [1:0] pinBus alu_oper_sel input.left [1:0] pinBus ins input.left [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol alu work:alu:NOFILE HIERBOX pin is_zero output.right pin op2_sel input.left pinBus R_rs1 input.left [31:0] pinBus R_rs2 input.left [31:0] pinBus alu_op input.left [1:0] pinBus alu_out output.right [31:0] pinBus sign_ext_imm input.left [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol data_mem work:data_mem:NOFILE HIERBOX pin clk input.left pin wr_mem_en input.left pinBus R_rs2 input.left [31:0] pinBus alu_out input.left [9:2] pinBus wr_data_mem output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol fetch work:fetch:NOFILE HIERBOX pin clk input.left pin is_branch input.left pin is_jump input.left pin is_zero input.left pin rst input.left pinBus curr_pc output.right [31:0] pinBus imm_gen input.left [31:0] pinBus pc_plus4 output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol immgen work:immgen:NOFILE HIERBOX pinBus imm_gen output.right [31:0] pinBus ins input.left [31:0] pinBus ins_sel input.left [1:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol instr_mem work:instr_mem:NOFILE HIERBOX pinBus address_index input.left [7:0] pinBus ins output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol main_control work:main_control:NOFILE HIERBOX pin is_branch output.right pin is_jump output.right pin oper2_sel output.right pin wr_en output.right pin wr_mem_en output.right pinBus alu_oper_sel output.right [1:0] pinBus imm_sel output.right [1:0] pinBus opcode input.left [6:0] pinBus wr_data_sel output.right [1:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol regfile work:regfile:NOFILE HIERBOX pin clk input.left pin wr_en input.left pinBus R_rs1 output.right [31:0] pinBus R_rs2 output.right [31:0] pinBus rd input.left [4:0] pinBus rs1 input.left [4:0] pinBus rs2 input.left [4:0] pinBus wr_data input.left [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol wr_back work:wr_back:NOFILE HIERBOX pinBus alu_out input.left [31:0] pinBus pc_plus4 input.left [31:0] pinBus wr_back_out output.right [31:0] pinBus wr_data_mem input.left [31:0] pinBus wr_data_sel input.left [1:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol RTL_RAM0 work GEN pin WCLK input.clk.left pin WE1 input.left pinBus RA1 input.left [9:2] pinBus RO1 output.right [31:0] pinBus WA1 input.left [9:2] pinBus WD1 input.left [31:0] fillcolor 1
load symbol RTL_AND work AND pin I0 input pin I1 input pin O output fillcolor 1
load symbol RTL_OR work OR pin I0 input pin I1 input pin O output fillcolor 1
load symbol RTL_ADD work RTL(+) pinBus I0 input.left [31:0] pinBus I1 input.left [31:0] pinBus O output.right [31:0] fillcolor 1
load symbol RTL_MUX work MUX pin S input.bot pinBus I0 input.left [31:0] pinBus I1 input.left [31:0] pinBus O output.right [31:0] fillcolor 1
load symbol RTL_ADD0 work RTL(+) pinBus I0 input.left [31:0] pinBus I1 input.left [2:0] pinBus O output.right [31:0] fillcolor 1
load symbol RTL_REG_ASYNC__BREG_1 work[31:0]ssww GEN pin C input.clk.left pin CLR input.top pinBus D input.left [31:0] pinBus Q output.right [31:0] fillcolor 1 sandwich 3 prop @bundle 32
load symbol RTL_NEQ work RTL(!=) pin O output.right pinBus I0 input.left [4:0] pinBus I1 input.left [4:0] fillcolor 1
load symbol RTL_RAM work GEN pin WCLK input.clk.left pin WE1 input.left pinBus RA2 input.left [4:0] pinBus RA3 input.left [4:0] pinBus RO2 output.right [31:0] pinBus RO3 output.right [31:0] pinBus WA1 input.left [4:0] pinBus WD1 input.left [31:0] fillcolor 1
load symbol RTL_MUX0 work MUX pinBus I0 input.left [31:0] pinBus I1 input.left [31:0] pinBus I2 input.left [31:0] pinBus I3 input.left [31:0] pinBus O output.right [31:0] pinBus S input.bot [1:0] fillcolor 1
load symbol RTL_SUB work RTL(-) pinBus I0 input.left [31:0] pinBus I1 input.left [31:0] pinBus O output.right [31:0] fillcolor 1
load symbol RTL_AND1 work AND pinBus I0 input [31:0] pinBus I1 input [31:0] pinBus O output [31:0] fillcolor 1
load symbol RTL_OR5 work OR pinBus I0 input [31:0] pinBus I1 input [31:0] pinBus O output [31:0] fillcolor 1
load symbol RTL_ROM5 work GEN pin O output.right pinBus A input.left [31:0] fillcolor 1
load symbol RTL_MUX5 work MUX pinBus I0 input.left [31:0] pinBus I1 input.left [31:0] pinBus I2 input.left [31:0] pinBus O output.right [31:0] pinBus S input.bot [1:0] fillcolor 1
load symbol RTL_ROM work GEN pinBus A input.left [7:0] pinBus O output.right [31:0] fillcolor 1
load symbol RTL_ROM0 work GEN pin O output.right pinBus A input.left [6:0] fillcolor 1
load symbol RTL_MUX1 work MUX pinBus I0 input.left [1:0] pinBus I1 input.left [1:0] pinBus I2 input.left [1:0] pinBus I3 input.left [1:0] pinBus O output.right [1:0] pinBus S input.bot [1:0] fillcolor 1
load symbol RTL_INV work INV pin I0 input pin O output fillcolor 1
load symbol RTL_MUX2 work MUX pin I0 input.left pin I1 input.left pin O output.right pin S input.bot fillcolor 1
load symbol RTL_LATCH work GEN pinBus D input.left [1:0] pinBus G input.left [1:0] pinBus Q output.right [1:0] fillcolor 1
load port clk input -pg 1 -lvl 0 -x 0 -y 150
load port rst input -pg 1 -lvl 0 -x 0 -y 250
load inst alu_control_inst alu_control work:alu_control:NOFILE -autohide -attr @cell(#000000) alu_control -attr @fillcolor #fafafa -pinBusAttr alu_op @name alu_op[1:0] -pinBusAttr alu_oper_sel @name alu_oper_sel[1:0] -pinBusAttr ins @name ins[31:0] -pg 1 -lvl 8 -x 6860 -y 308
load inst alu_inst alu work:alu:NOFILE -autohide -attr @cell(#000000) alu -attr @fillcolor #fafafa -pinBusAttr R_rs1 @name R_rs1[31:0] -pinBusAttr R_rs2 @name R_rs2[31:0] -pinBusAttr alu_op @name alu_op[1:0] -pinBusAttr alu_out @name alu_out[31:0] -pinBusAttr sign_ext_imm @name sign_ext_imm[31:0] -pg 1 -lvl 4 -x 2570 -y 108
load inst data_mem_inst data_mem work:data_mem:NOFILE -unfold -autohide -attr @cell(#000000) data_mem -attr @fillcolor #fafafa -pinBusAttr R_rs2 @name R_rs2[31:0] -pinBusAttr alu_out @name alu_out[9:2] -pinBusAttr wr_data_mem @name wr_data_mem[31:0] -pg 1 -lvl 1 -x 160 -y 108
load inst fetch_inst fetch work:fetch:NOFILE -unfold -autohide -attr @cell(#000000) fetch -attr @fillcolor #fafafa -pinBusAttr curr_pc @name curr_pc[31:0] -pinBusAttr imm_gen @name imm_gen[31:0] -pinBusAttr pc_plus4 @name pc_plus4[31:0] -pg 1 -lvl 5 -x 4010 -y 108
load inst immgen_inst immgen work:immgen:NOFILE -autohide -attr @cell(#000000) immgen -attr @fillcolor #fafafa -pinBusAttr imm_gen @name imm_gen[31:0] -pinBusAttr ins @name ins[31:0] -pinBusAttr ins_sel @name ins_sel[1:0] -pg 1 -lvl 3 -x 1500 -y 496
load inst instr_mem_inst instr_mem work:instr_mem:NOFILE -autohide -attr @cell(#000000) instr_mem -attr @fillcolor #fafafa -pinBusAttr address_index @name address_index[7:0] -pinBusAttr ins @name ins[31:0] -pg 1 -lvl 6 -x 5470 -y 148
load inst main_control_inst main_control work:main_control:NOFILE -autohide -attr @cell(#000000) main_control -attr @fillcolor #fafafa -pinBusAttr alu_oper_sel @name alu_oper_sel[1:0] -pinBusAttr imm_sel @name imm_sel[1:0] -pinBusAttr opcode @name opcode[6:0] -pinBusAttr wr_data_sel @name wr_data_sel[1:0] -pg 1 -lvl 7 -x 5980 -y 88
load inst regfile_inst regfile work:regfile:NOFILE -autohide -attr @cell(#000000) regfile -attr @fillcolor #fafafa -pinBusAttr R_rs1 @name R_rs1[31:0] -pinBusAttr R_rs2 @name R_rs2[31:0] -pinBusAttr rd @name rd[4:0] -pinBusAttr rs1 @name rs1[4:0] -pinBusAttr rs2 @name rs2[4:0] -pinBusAttr wr_data @name wr_data[31:0] -pg 1 -lvl 3 -x 1500 -y 68
load inst wr_back_inst wr_back work:wr_back:NOFILE -autohide -attr @cell(#000000) wr_back -attr @fillcolor #fafafa -pinBusAttr alu_out @name alu_out[31:0] -pinBusAttr pc_plus4 @name pc_plus4[31:0] -pinBusAttr wr_back_out @name wr_back_out[31:0] -pinBusAttr wr_data_mem @name wr_data_mem[31:0] -pinBusAttr wr_data_sel @name wr_data_sel[1:0] -pg 1 -lvl 2 -x 770 -y 108
load inst data_mem_inst|data_mem_file_s_reg RTL_RAM0 work -hier data_mem_inst -attr @cell(#000000) RTL_RAM -attr @name data_mem_file_s_reg -pinBusAttr RA1 @name RA1[9:2] -pinBusAttr RO1 @name RO1[31:0] -pinBusAttr WA1 @name WA1[9:2] -pinBusAttr WD1 @name WD1[31:0] -pg 1 -lvl 1 -x 240 -y 178
load inst fetch_inst|mux_sel0_i RTL_AND work -hier fetch_inst -attr @cell(#000000) RTL_AND -attr @name mux_sel0_i -pg 1 -lvl 1 -x 4090 -y 328
load inst fetch_inst|mux_sel_i RTL_OR work -hier fetch_inst -attr @cell(#000000) RTL_OR -attr @name mux_sel_i -pg 1 -lvl 2 -x 4300 -y 368
load inst fetch_inst|new_pc0_i RTL_ADD work -hier fetch_inst -attr @cell(#000000) RTL_ADD -attr @name new_pc0_i -pinBusAttr I0 @name I0[31:0] -pinBusAttr I1 @name I1[31:0] -pinBusAttr O @name O[31:0] -pg 1 -lvl 2 -x 4300 -y 128
load inst fetch_inst|new_pc_i RTL_MUX work -hier fetch_inst -attr @cell(#000000) RTL_MUX -attr @name new_pc_i -pinBusAttr I0 @name I0[31:0] -pinBusAttr I0 @attr S=1'b1 -pinBusAttr I1 @name I1[31:0] -pinBusAttr I1 @attr S=default -pinBusAttr O @name O[31:0] -pg 1 -lvl 3 -x 4570 -y 238
load inst fetch_inst|plusOp_i RTL_ADD0 work -hier fetch_inst -attr @cell(#000000) RTL_ADD -attr @name plusOp_i -pinBusAttr I0 @name I0[31:0] -pinBusAttr I1 @name I1[2:0] -pinBusAttr I1 @attr V=B\"100\" -pinBusAttr O @name O[31:0] -pg 1 -lvl 4 -x 4850 -y 328
load inst fetch_inst|curr_pc_s_reg[31:0] RTL_REG_ASYNC__BREG_1 work[31:0]ssww -hier fetch_inst -attr @cell(#000000) RTL_REG_ASYNC -attr @name curr_pc_s_reg[31:0] -pg 1 -lvl 4 -x 4850 -y 188
load inst regfile_inst|RTL_AND RTL_AND work -hier regfile_inst -attr @cell(#000000) RTL_AND -attr @name RTL_AND -pg 1 -lvl 2 -x 1780 -y 128
load inst regfile_inst|RTL_NEQ RTL_NEQ work -hier regfile_inst -attr @cell(#000000) RTL_NEQ -attr @name RTL_NEQ -pinBusAttr I0 @name I0[4:0] -pinBusAttr I1 @name I1[4:0] -pg 1 -lvl 1 -x 1620 -y 108
load inst regfile_inst|reg_file_s_reg RTL_RAM work -hier regfile_inst -attr @cell(#000000) RTL_RAM -attr @name reg_file_s_reg -pinBusAttr RA2 @name RA2[4:0] -pinBusAttr RA3 @name RA3[4:0] -pinBusAttr RO2 @name RO2[31:0] -pinBusAttr RO3 @name RO3[31:0] -pinBusAttr WA1 @name WA1[4:0] -pinBusAttr WD1 @name WD1[31:0] -pg 1 -lvl 3 -x 1930 -y 168
load inst immgen_inst|imm_gen_i RTL_MUX0 work -hier immgen_inst -attr @cell(#000000) RTL_MUX -attr @name imm_gen_i -pinBusAttr I0 @name I0[31:0] -pinBusAttr I0 @attr S=2'b00 -pinBusAttr I1 @name I1[31:0] -pinBusAttr I1 @attr S=2'b01 -pinBusAttr I2 @name I2[31:0] -pinBusAttr I2 @attr S=2'b10 -pinBusAttr I3 @name I3[31:0] -pinBusAttr I3 @attr S=default -pinBusAttr O @name O[31:0] -pinBusAttr S @name S[1:0] -pg 1 -lvl 1 -x 1680 -y 546
load inst alu_inst|alu_out_s0_i RTL_ADD work -hier alu_inst -attr @cell(#000000) RTL_ADD -attr @name alu_out_s0_i -pinBusAttr I0 @name I0[31:0] -pinBusAttr I1 @name I1[31:0] -pinBusAttr O @name O[31:0] -pg 1 -lvl 2 -x 2970 -y 128
load inst alu_inst|alu_out_s0_i__0 RTL_SUB work -hier alu_inst -attr @cell(#000000) RTL_SUB -attr @name alu_out_s0_i__0 -pinBusAttr I0 @name I0[31:0] -pinBusAttr I1 @name I1[31:0] -pinBusAttr O @name O[31:0] -pg 1 -lvl 2 -x 2970 -y 218
load inst alu_inst|alu_out_s0_i__1 RTL_AND1 work -hier alu_inst -attr @cell(#000000) RTL_AND -attr @name alu_out_s0_i__1 -pinBusAttr I0 @name I0[31:0] -pinBusAttr I1 @name I1[31:0] -pinBusAttr O @name O[31:0] -pg 1 -lvl 2 -x 2970 -y 318
load inst alu_inst|alu_out_s0_i__2 RTL_OR5 work -hier alu_inst -attr @cell(#000000) RTL_OR -attr @name alu_out_s0_i__2 -pinBusAttr I0 @name I0[31:0] -pinBusAttr I1 @name I1[31:0] -pinBusAttr O @name O[31:0] -pg 1 -lvl 2 -x 2970 -y 388
load inst alu_inst|alu_out_s_i RTL_MUX0 work -hier alu_inst -attr @cell(#000000) RTL_MUX -attr @name alu_out_s_i -pinBusAttr I0 @name I0[31:0] -pinBusAttr I0 @attr S=2'b00 -pinBusAttr I1 @name I1[31:0] -pinBusAttr I1 @attr S=2'b01 -pinBusAttr I2 @name I2[31:0] -pinBusAttr I2 @attr S=2'b10 -pinBusAttr I3 @name I3[31:0] -pinBusAttr I3 @attr S=default -pinBusAttr O @name O[31:0] -pinBusAttr S @name S[1:0] -pg 1 -lvl 3 -x 3290 -y 228
load inst alu_inst|is_zero_s_i RTL_ROM5 work -hier alu_inst -attr @cell(#000000) RTL_ROM -attr @name is_zero_s_i -pinBusAttr A @name A[31:0] -pg 1 -lvl 4 -x 3440 -y 228
load inst alu_inst|op2_i RTL_MUX work -hier alu_inst -attr @cell(#000000) RTL_MUX -attr @name op2_i -pinBusAttr I0 @name I0[31:0] -pinBusAttr I0 @attr S=1'b0 -pinBusAttr I1 @name I1[31:0] -pinBusAttr I1 @attr S=default -pinBusAttr O @name O[31:0] -pg 1 -lvl 1 -x 2750 -y 328
load inst wr_back_inst|wr_back_out_i RTL_MUX5 work -hier wr_back_inst -attr @cell(#000000) RTL_MUX -attr @name wr_back_out_i -pinBusAttr I0 @name I0[31:0] -pinBusAttr I0 @attr S=2'b00 -pinBusAttr I1 @name I1[31:0] -pinBusAttr I1 @attr S=2'b01 -pinBusAttr I2 @name I2[31:0] -pinBusAttr I2 @attr S=2'b10 -pinBusAttr O @name O[31:0] -pinBusAttr S @name S[1:0] -pg 1 -lvl 1 -x 950 -y 148
load inst instr_mem_inst|ins_i RTL_ROM work -hier instr_mem_inst -attr @cell(#000000) RTL_ROM -attr @name ins_i -pinBusAttr A @name A[7:0] -pinBusAttr O @name O[31:0] -pg 1 -lvl 1 -x 5510 -y 168
load inst main_control_inst|imm_sel0_i RTL_OR work -hier main_control_inst -attr @cell(#000000) RTL_OR -attr @name imm_sel0_i -pg 1 -lvl 2 -x 6280 -y 398
load inst main_control_inst|imm_sel0_i__0 RTL_OR work -hier main_control_inst -attr @cell(#000000) RTL_OR -attr @name imm_sel0_i__0 -pg 1 -lvl 2 -x 6280 -y 228
load inst main_control_inst|is_b_i RTL_ROM0 work -hier main_control_inst -attr @cell(#000000) RTL_ROM -attr @name is_b_i -pinBusAttr A @name A[6:0] -pg 1 -lvl 1 -x 6080 -y 108
load inst main_control_inst|is_i_i RTL_ROM0 work -hier main_control_inst -attr @cell(#000000) RTL_ROM -attr @name is_i_i -pinBusAttr A @name A[6:0] -pg 1 -lvl 1 -x 6080 -y 398
load inst main_control_inst|is_j_i RTL_ROM0 work -hier main_control_inst -attr @cell(#000000) RTL_ROM -attr @name is_j_i -pinBusAttr A @name A[6:0] -pg 1 -lvl 1 -x 6080 -y 488
load inst main_control_inst|is_r_i RTL_ROM0 work -hier main_control_inst -attr @cell(#000000) RTL_ROM -attr @name is_r_i -pinBusAttr A @name A[6:0] -pg 1 -lvl 1 -x 6080 -y 198
load inst main_control_inst|is_s_i RTL_ROM0 work -hier main_control_inst -attr @cell(#000000) RTL_ROM -attr @name is_s_i -pinBusAttr A @name A[6:0] -pg 1 -lvl 1 -x 6080 -y 578
load inst main_control_inst|oper2_sel_i RTL_OR work -hier main_control_inst -attr @cell(#000000) RTL_OR -attr @name oper2_sel_i -pg 1 -lvl 2 -x 6280 -y 498
load inst main_control_inst|wr_en0_i RTL_OR work -hier main_control_inst -attr @cell(#000000) RTL_OR -attr @name wr_en0_i -pg 1 -lvl 1 -x 6080 -y 298
load inst main_control_inst|wr_en_i RTL_OR work -hier main_control_inst -attr @cell(#000000) RTL_OR -attr @name wr_en_i -pg 1 -lvl 2 -x 6280 -y 328
load inst alu_control_inst|alu_op_i RTL_MUX1 work -hier alu_control_inst -attr @cell(#000000) RTL_MUX -attr @name alu_op_i -pinBusAttr I0 @name I0[1:0] -pinBusAttr I0 @attr S=2'b00 -pinBusAttr I1 @name I1[1:0] -pinBusAttr I1 @attr V=B\"01\",\ S=2'b01 -pinBusAttr I2 @name I2[1:0] -pinBusAttr I2 @attr S=2'b10 -pinBusAttr I3 @name I3[1:0] -pinBusAttr I3 @attr S=default -pinBusAttr O @name O[1:0] -pinBusAttr S @name S[1:0] -pg 1 -lvl 4 -x 7710 -y 368
load inst alu_control_inst|alu_op_s0_i RTL_INV work -hier alu_control_inst -attr @cell(#000000) RTL_INV -attr @name alu_op_s0_i -pg 1 -lvl 1 -x 6940 -y 378
load inst alu_control_inst|alu_op_s_i RTL_MUX2 work -hier alu_control_inst -attr @cell(#000000) RTL_MUX -attr @name alu_op_s_i -pinAttr I0 @attr S=1'b0 -pinAttr I1 @attr S=default -pg 1 -lvl 2 -x 7150 -y 368
load inst alu_control_inst|alu_op_s_reg RTL_LATCH work -hier alu_control_inst -attr @cell(#000000) RTL_LATCH -attr @name alu_op_s_reg -pinBusAttr D @name D[1:0] -pinBusAttr G @name G[1:0] -pinBusAttr G @attr V=B\"01\" -pinBusAttr Q @name Q[1:0] -pg 1 -lvl 3 -x 7360 -y 368
load net R_rs1[0] -attr @rip R_rs1[0] -pin alu_inst R_rs1[0] -pin regfile_inst R_rs1[0]
load net R_rs1[10] -attr @rip R_rs1[10] -pin alu_inst R_rs1[10] -pin regfile_inst R_rs1[10]
load net R_rs1[11] -attr @rip R_rs1[11] -pin alu_inst R_rs1[11] -pin regfile_inst R_rs1[11]
load net R_rs1[12] -attr @rip R_rs1[12] -pin alu_inst R_rs1[12] -pin regfile_inst R_rs1[12]
load net R_rs1[13] -attr @rip R_rs1[13] -pin alu_inst R_rs1[13] -pin regfile_inst R_rs1[13]
load net R_rs1[14] -attr @rip R_rs1[14] -pin alu_inst R_rs1[14] -pin regfile_inst R_rs1[14]
load net R_rs1[15] -attr @rip R_rs1[15] -pin alu_inst R_rs1[15] -pin regfile_inst R_rs1[15]
load net R_rs1[16] -attr @rip R_rs1[16] -pin alu_inst R_rs1[16] -pin regfile_inst R_rs1[16]
load net R_rs1[17] -attr @rip R_rs1[17] -pin alu_inst R_rs1[17] -pin regfile_inst R_rs1[17]
load net R_rs1[18] -attr @rip R_rs1[18] -pin alu_inst R_rs1[18] -pin regfile_inst R_rs1[18]
load net R_rs1[19] -attr @rip R_rs1[19] -pin alu_inst R_rs1[19] -pin regfile_inst R_rs1[19]
load net R_rs1[1] -attr @rip R_rs1[1] -pin alu_inst R_rs1[1] -pin regfile_inst R_rs1[1]
load net R_rs1[20] -attr @rip R_rs1[20] -pin alu_inst R_rs1[20] -pin regfile_inst R_rs1[20]
load net R_rs1[21] -attr @rip R_rs1[21] -pin alu_inst R_rs1[21] -pin regfile_inst R_rs1[21]
load net R_rs1[22] -attr @rip R_rs1[22] -pin alu_inst R_rs1[22] -pin regfile_inst R_rs1[22]
load net R_rs1[23] -attr @rip R_rs1[23] -pin alu_inst R_rs1[23] -pin regfile_inst R_rs1[23]
load net R_rs1[24] -attr @rip R_rs1[24] -pin alu_inst R_rs1[24] -pin regfile_inst R_rs1[24]
load net R_rs1[25] -attr @rip R_rs1[25] -pin alu_inst R_rs1[25] -pin regfile_inst R_rs1[25]
load net R_rs1[26] -attr @rip R_rs1[26] -pin alu_inst R_rs1[26] -pin regfile_inst R_rs1[26]
load net R_rs1[27] -attr @rip R_rs1[27] -pin alu_inst R_rs1[27] -pin regfile_inst R_rs1[27]
load net R_rs1[28] -attr @rip R_rs1[28] -pin alu_inst R_rs1[28] -pin regfile_inst R_rs1[28]
load net R_rs1[29] -attr @rip R_rs1[29] -pin alu_inst R_rs1[29] -pin regfile_inst R_rs1[29]
load net R_rs1[2] -attr @rip R_rs1[2] -pin alu_inst R_rs1[2] -pin regfile_inst R_rs1[2]
load net R_rs1[30] -attr @rip R_rs1[30] -pin alu_inst R_rs1[30] -pin regfile_inst R_rs1[30]
load net R_rs1[31] -attr @rip R_rs1[31] -pin alu_inst R_rs1[31] -pin regfile_inst R_rs1[31]
load net R_rs1[3] -attr @rip R_rs1[3] -pin alu_inst R_rs1[3] -pin regfile_inst R_rs1[3]
load net R_rs1[4] -attr @rip R_rs1[4] -pin alu_inst R_rs1[4] -pin regfile_inst R_rs1[4]
load net R_rs1[5] -attr @rip R_rs1[5] -pin alu_inst R_rs1[5] -pin regfile_inst R_rs1[5]
load net R_rs1[6] -attr @rip R_rs1[6] -pin alu_inst R_rs1[6] -pin regfile_inst R_rs1[6]
load net R_rs1[7] -attr @rip R_rs1[7] -pin alu_inst R_rs1[7] -pin regfile_inst R_rs1[7]
load net R_rs1[8] -attr @rip R_rs1[8] -pin alu_inst R_rs1[8] -pin regfile_inst R_rs1[8]
load net R_rs1[9] -attr @rip R_rs1[9] -pin alu_inst R_rs1[9] -pin regfile_inst R_rs1[9]
load net R_rs2[0] -attr @rip R_rs2[0] -pin alu_inst R_rs2[0] -pin data_mem_inst R_rs2[0] -pin regfile_inst R_rs2[0]
load net R_rs2[10] -attr @rip R_rs2[10] -pin alu_inst R_rs2[10] -pin data_mem_inst R_rs2[10] -pin regfile_inst R_rs2[10]
load net R_rs2[11] -attr @rip R_rs2[11] -pin alu_inst R_rs2[11] -pin data_mem_inst R_rs2[11] -pin regfile_inst R_rs2[11]
load net R_rs2[12] -attr @rip R_rs2[12] -pin alu_inst R_rs2[12] -pin data_mem_inst R_rs2[12] -pin regfile_inst R_rs2[12]
load net R_rs2[13] -attr @rip R_rs2[13] -pin alu_inst R_rs2[13] -pin data_mem_inst R_rs2[13] -pin regfile_inst R_rs2[13]
load net R_rs2[14] -attr @rip R_rs2[14] -pin alu_inst R_rs2[14] -pin data_mem_inst R_rs2[14] -pin regfile_inst R_rs2[14]
load net R_rs2[15] -attr @rip R_rs2[15] -pin alu_inst R_rs2[15] -pin data_mem_inst R_rs2[15] -pin regfile_inst R_rs2[15]
load net R_rs2[16] -attr @rip R_rs2[16] -pin alu_inst R_rs2[16] -pin data_mem_inst R_rs2[16] -pin regfile_inst R_rs2[16]
load net R_rs2[17] -attr @rip R_rs2[17] -pin alu_inst R_rs2[17] -pin data_mem_inst R_rs2[17] -pin regfile_inst R_rs2[17]
load net R_rs2[18] -attr @rip R_rs2[18] -pin alu_inst R_rs2[18] -pin data_mem_inst R_rs2[18] -pin regfile_inst R_rs2[18]
load net R_rs2[19] -attr @rip R_rs2[19] -pin alu_inst R_rs2[19] -pin data_mem_inst R_rs2[19] -pin regfile_inst R_rs2[19]
load net R_rs2[1] -attr @rip R_rs2[1] -pin alu_inst R_rs2[1] -pin data_mem_inst R_rs2[1] -pin regfile_inst R_rs2[1]
load net R_rs2[20] -attr @rip R_rs2[20] -pin alu_inst R_rs2[20] -pin data_mem_inst R_rs2[20] -pin regfile_inst R_rs2[20]
load net R_rs2[21] -attr @rip R_rs2[21] -pin alu_inst R_rs2[21] -pin data_mem_inst R_rs2[21] -pin regfile_inst R_rs2[21]
load net R_rs2[22] -attr @rip R_rs2[22] -pin alu_inst R_rs2[22] -pin data_mem_inst R_rs2[22] -pin regfile_inst R_rs2[22]
load net R_rs2[23] -attr @rip R_rs2[23] -pin alu_inst R_rs2[23] -pin data_mem_inst R_rs2[23] -pin regfile_inst R_rs2[23]
load net R_rs2[24] -attr @rip R_rs2[24] -pin alu_inst R_rs2[24] -pin data_mem_inst R_rs2[24] -pin regfile_inst R_rs2[24]
load net R_rs2[25] -attr @rip R_rs2[25] -pin alu_inst R_rs2[25] -pin data_mem_inst R_rs2[25] -pin regfile_inst R_rs2[25]
load net R_rs2[26] -attr @rip R_rs2[26] -pin alu_inst R_rs2[26] -pin data_mem_inst R_rs2[26] -pin regfile_inst R_rs2[26]
load net R_rs2[27] -attr @rip R_rs2[27] -pin alu_inst R_rs2[27] -pin data_mem_inst R_rs2[27] -pin regfile_inst R_rs2[27]
load net R_rs2[28] -attr @rip R_rs2[28] -pin alu_inst R_rs2[28] -pin data_mem_inst R_rs2[28] -pin regfile_inst R_rs2[28]
load net R_rs2[29] -attr @rip R_rs2[29] -pin alu_inst R_rs2[29] -pin data_mem_inst R_rs2[29] -pin regfile_inst R_rs2[29]
load net R_rs2[2] -attr @rip R_rs2[2] -pin alu_inst R_rs2[2] -pin data_mem_inst R_rs2[2] -pin regfile_inst R_rs2[2]
load net R_rs2[30] -attr @rip R_rs2[30] -pin alu_inst R_rs2[30] -pin data_mem_inst R_rs2[30] -pin regfile_inst R_rs2[30]
load net R_rs2[31] -attr @rip R_rs2[31] -pin alu_inst R_rs2[31] -pin data_mem_inst R_rs2[31] -pin regfile_inst R_rs2[31]
load net R_rs2[3] -attr @rip R_rs2[3] -pin alu_inst R_rs2[3] -pin data_mem_inst R_rs2[3] -pin regfile_inst R_rs2[3]
load net R_rs2[4] -attr @rip R_rs2[4] -pin alu_inst R_rs2[4] -pin data_mem_inst R_rs2[4] -pin regfile_inst R_rs2[4]
load net R_rs2[5] -attr @rip R_rs2[5] -pin alu_inst R_rs2[5] -pin data_mem_inst R_rs2[5] -pin regfile_inst R_rs2[5]
load net R_rs2[6] -attr @rip R_rs2[6] -pin alu_inst R_rs2[6] -pin data_mem_inst R_rs2[6] -pin regfile_inst R_rs2[6]
load net R_rs2[7] -attr @rip R_rs2[7] -pin alu_inst R_rs2[7] -pin data_mem_inst R_rs2[7] -pin regfile_inst R_rs2[7]
load net R_rs2[8] -attr @rip R_rs2[8] -pin alu_inst R_rs2[8] -pin data_mem_inst R_rs2[8] -pin regfile_inst R_rs2[8]
load net R_rs2[9] -attr @rip R_rs2[9] -pin alu_inst R_rs2[9] -pin data_mem_inst R_rs2[9] -pin regfile_inst R_rs2[9]
load net alu_op[0] -attr @rip alu_op[0] -pin alu_control_inst alu_op[0] -pin alu_inst alu_op[0]
load net alu_op[1] -attr @rip alu_op[1] -pin alu_control_inst alu_op[1] -pin alu_inst alu_op[1]
load net alu_oper_sel[0] -attr @rip alu_oper_sel[0] -pin alu_control_inst alu_oper_sel[0] -pin main_control_inst alu_oper_sel[0]
load net alu_oper_sel[1] -attr @rip alu_oper_sel[1] -pin alu_control_inst alu_oper_sel[1] -pin main_control_inst alu_oper_sel[1]
load net alu_out[0] -attr @rip alu_out[0] -pin alu_inst alu_out[0] -pin wr_back_inst alu_out[0]
load net alu_out[10] -attr @rip alu_out[10] -pin alu_inst alu_out[10] -pin wr_back_inst alu_out[10]
load net alu_out[11] -attr @rip alu_out[11] -pin alu_inst alu_out[11] -pin wr_back_inst alu_out[11]
load net alu_out[12] -attr @rip alu_out[12] -pin alu_inst alu_out[12] -pin wr_back_inst alu_out[12]
load net alu_out[13] -attr @rip alu_out[13] -pin alu_inst alu_out[13] -pin wr_back_inst alu_out[13]
load net alu_out[14] -attr @rip alu_out[14] -pin alu_inst alu_out[14] -pin wr_back_inst alu_out[14]
load net alu_out[15] -attr @rip alu_out[15] -pin alu_inst alu_out[15] -pin wr_back_inst alu_out[15]
load net alu_out[16] -attr @rip alu_out[16] -pin alu_inst alu_out[16] -pin wr_back_inst alu_out[16]
load net alu_out[17] -attr @rip alu_out[17] -pin alu_inst alu_out[17] -pin wr_back_inst alu_out[17]
load net alu_out[18] -attr @rip alu_out[18] -pin alu_inst alu_out[18] -pin wr_back_inst alu_out[18]
load net alu_out[19] -attr @rip alu_out[19] -pin alu_inst alu_out[19] -pin wr_back_inst alu_out[19]
load net alu_out[1] -attr @rip alu_out[1] -pin alu_inst alu_out[1] -pin wr_back_inst alu_out[1]
load net alu_out[20] -attr @rip alu_out[20] -pin alu_inst alu_out[20] -pin wr_back_inst alu_out[20]
load net alu_out[21] -attr @rip alu_out[21] -pin alu_inst alu_out[21] -pin wr_back_inst alu_out[21]
load net alu_out[22] -attr @rip alu_out[22] -pin alu_inst alu_out[22] -pin wr_back_inst alu_out[22]
load net alu_out[23] -attr @rip alu_out[23] -pin alu_inst alu_out[23] -pin wr_back_inst alu_out[23]
load net alu_out[24] -attr @rip alu_out[24] -pin alu_inst alu_out[24] -pin wr_back_inst alu_out[24]
load net alu_out[25] -attr @rip alu_out[25] -pin alu_inst alu_out[25] -pin wr_back_inst alu_out[25]
load net alu_out[26] -attr @rip alu_out[26] -pin alu_inst alu_out[26] -pin wr_back_inst alu_out[26]
load net alu_out[27] -attr @rip alu_out[27] -pin alu_inst alu_out[27] -pin wr_back_inst alu_out[27]
load net alu_out[28] -attr @rip alu_out[28] -pin alu_inst alu_out[28] -pin wr_back_inst alu_out[28]
load net alu_out[29] -attr @rip alu_out[29] -pin alu_inst alu_out[29] -pin wr_back_inst alu_out[29]
load net alu_out[2] -attr @rip alu_out[2] -pin alu_inst alu_out[2] -pin data_mem_inst alu_out[2] -pin wr_back_inst alu_out[2]
load net alu_out[30] -attr @rip alu_out[30] -pin alu_inst alu_out[30] -pin wr_back_inst alu_out[30]
load net alu_out[31] -attr @rip alu_out[31] -pin alu_inst alu_out[31] -pin wr_back_inst alu_out[31]
load net alu_out[3] -attr @rip alu_out[3] -pin alu_inst alu_out[3] -pin data_mem_inst alu_out[3] -pin wr_back_inst alu_out[3]
load net alu_out[4] -attr @rip alu_out[4] -pin alu_inst alu_out[4] -pin data_mem_inst alu_out[4] -pin wr_back_inst alu_out[4]
load net alu_out[5] -attr @rip alu_out[5] -pin alu_inst alu_out[5] -pin data_mem_inst alu_out[5] -pin wr_back_inst alu_out[5]
load net alu_out[6] -attr @rip alu_out[6] -pin alu_inst alu_out[6] -pin data_mem_inst alu_out[6] -pin wr_back_inst alu_out[6]
load net alu_out[7] -attr @rip alu_out[7] -pin alu_inst alu_out[7] -pin data_mem_inst alu_out[7] -pin wr_back_inst alu_out[7]
load net alu_out[8] -attr @rip alu_out[8] -pin alu_inst alu_out[8] -pin data_mem_inst alu_out[8] -pin wr_back_inst alu_out[8]
load net alu_out[9] -attr @rip alu_out[9] -pin alu_inst alu_out[9] -pin data_mem_inst alu_out[9] -pin wr_back_inst alu_out[9]
load net clk -port clk -pin data_mem_inst clk -pin fetch_inst clk -pin regfile_inst clk
netloc clk 1 0 5 40 298 570J 258 1310 318 2350J 458 3690J
load net curr_pc[2] -attr @rip curr_pc[2] -pin fetch_inst curr_pc[2] -pin instr_mem_inst address_index[0]
load net curr_pc[3] -attr @rip curr_pc[3] -pin fetch_inst curr_pc[3] -pin instr_mem_inst address_index[1]
load net curr_pc[4] -attr @rip curr_pc[4] -pin fetch_inst curr_pc[4] -pin instr_mem_inst address_index[2]
load net curr_pc[5] -attr @rip curr_pc[5] -pin fetch_inst curr_pc[5] -pin instr_mem_inst address_index[3]
load net curr_pc[6] -attr @rip curr_pc[6] -pin fetch_inst curr_pc[6] -pin instr_mem_inst address_index[4]
load net curr_pc[7] -attr @rip curr_pc[7] -pin fetch_inst curr_pc[7] -pin instr_mem_inst address_index[5]
load net curr_pc[8] -attr @rip curr_pc[8] -pin fetch_inst curr_pc[8] -pin instr_mem_inst address_index[6]
load net curr_pc[9] -attr @rip curr_pc[9] -pin fetch_inst curr_pc[9] -pin instr_mem_inst address_index[7]
load net imm_gen[0] -attr @rip imm_gen[0] -pin alu_inst sign_ext_imm[0] -pin fetch_inst imm_gen[0] -pin immgen_inst imm_gen[0]
load net imm_gen[10] -attr @rip imm_gen[10] -pin alu_inst sign_ext_imm[10] -pin fetch_inst imm_gen[10] -pin immgen_inst imm_gen[10]
load net imm_gen[11] -attr @rip imm_gen[11] -pin alu_inst sign_ext_imm[11] -pin fetch_inst imm_gen[11] -pin immgen_inst imm_gen[11]
load net imm_gen[12] -attr @rip imm_gen[12] -pin alu_inst sign_ext_imm[12] -pin fetch_inst imm_gen[12] -pin immgen_inst imm_gen[12]
load net imm_gen[13] -attr @rip imm_gen[13] -pin alu_inst sign_ext_imm[13] -pin fetch_inst imm_gen[13] -pin immgen_inst imm_gen[13]
load net imm_gen[14] -attr @rip imm_gen[14] -pin alu_inst sign_ext_imm[14] -pin fetch_inst imm_gen[14] -pin immgen_inst imm_gen[14]
load net imm_gen[15] -attr @rip imm_gen[15] -pin alu_inst sign_ext_imm[15] -pin fetch_inst imm_gen[15] -pin immgen_inst imm_gen[15]
load net imm_gen[16] -attr @rip imm_gen[16] -pin alu_inst sign_ext_imm[16] -pin fetch_inst imm_gen[16] -pin immgen_inst imm_gen[16]
load net imm_gen[17] -attr @rip imm_gen[17] -pin alu_inst sign_ext_imm[17] -pin fetch_inst imm_gen[17] -pin immgen_inst imm_gen[17]
load net imm_gen[18] -attr @rip imm_gen[18] -pin alu_inst sign_ext_imm[18] -pin fetch_inst imm_gen[18] -pin immgen_inst imm_gen[18]
load net imm_gen[19] -attr @rip imm_gen[19] -pin alu_inst sign_ext_imm[19] -pin fetch_inst imm_gen[19] -pin immgen_inst imm_gen[19]
load net imm_gen[1] -attr @rip imm_gen[1] -pin alu_inst sign_ext_imm[1] -pin fetch_inst imm_gen[1] -pin immgen_inst imm_gen[1]
load net imm_gen[20] -attr @rip imm_gen[20] -pin alu_inst sign_ext_imm[20] -pin fetch_inst imm_gen[20] -pin immgen_inst imm_gen[20]
load net imm_gen[21] -attr @rip imm_gen[21] -pin alu_inst sign_ext_imm[21] -pin fetch_inst imm_gen[21] -pin immgen_inst imm_gen[21]
load net imm_gen[22] -attr @rip imm_gen[22] -pin alu_inst sign_ext_imm[22] -pin fetch_inst imm_gen[22] -pin immgen_inst imm_gen[22]
load net imm_gen[23] -attr @rip imm_gen[23] -pin alu_inst sign_ext_imm[23] -pin fetch_inst imm_gen[23] -pin immgen_inst imm_gen[23]
load net imm_gen[24] -attr @rip imm_gen[24] -pin alu_inst sign_ext_imm[24] -pin fetch_inst imm_gen[24] -pin immgen_inst imm_gen[24]
load net imm_gen[25] -attr @rip imm_gen[25] -pin alu_inst sign_ext_imm[25] -pin fetch_inst imm_gen[25] -pin immgen_inst imm_gen[25]
load net imm_gen[26] -attr @rip imm_gen[26] -pin alu_inst sign_ext_imm[26] -pin fetch_inst imm_gen[26] -pin immgen_inst imm_gen[26]
load net imm_gen[27] -attr @rip imm_gen[27] -pin alu_inst sign_ext_imm[27] -pin fetch_inst imm_gen[27] -pin immgen_inst imm_gen[27]
load net imm_gen[28] -attr @rip imm_gen[28] -pin alu_inst sign_ext_imm[28] -pin fetch_inst imm_gen[28] -pin immgen_inst imm_gen[28]
load net imm_gen[29] -attr @rip imm_gen[29] -pin alu_inst sign_ext_imm[29] -pin fetch_inst imm_gen[29] -pin immgen_inst imm_gen[29]
load net imm_gen[2] -attr @rip imm_gen[2] -pin alu_inst sign_ext_imm[2] -pin fetch_inst imm_gen[2] -pin immgen_inst imm_gen[2]
load net imm_gen[30] -attr @rip imm_gen[30] -pin alu_inst sign_ext_imm[30] -pin fetch_inst imm_gen[30] -pin immgen_inst imm_gen[30]
load net imm_gen[31] -attr @rip imm_gen[31] -pin alu_inst sign_ext_imm[31] -pin fetch_inst imm_gen[31] -pin immgen_inst imm_gen[31]
load net imm_gen[3] -attr @rip imm_gen[3] -pin alu_inst sign_ext_imm[3] -pin fetch_inst imm_gen[3] -pin immgen_inst imm_gen[3]
load net imm_gen[4] -attr @rip imm_gen[4] -pin alu_inst sign_ext_imm[4] -pin fetch_inst imm_gen[4] -pin immgen_inst imm_gen[4]
load net imm_gen[5] -attr @rip imm_gen[5] -pin alu_inst sign_ext_imm[5] -pin fetch_inst imm_gen[5] -pin immgen_inst imm_gen[5]
load net imm_gen[6] -attr @rip imm_gen[6] -pin alu_inst sign_ext_imm[6] -pin fetch_inst imm_gen[6] -pin immgen_inst imm_gen[6]
load net imm_gen[7] -attr @rip imm_gen[7] -pin alu_inst sign_ext_imm[7] -pin fetch_inst imm_gen[7] -pin immgen_inst imm_gen[7]
load net imm_gen[8] -attr @rip imm_gen[8] -pin alu_inst sign_ext_imm[8] -pin fetch_inst imm_gen[8] -pin immgen_inst imm_gen[8]
load net imm_gen[9] -attr @rip imm_gen[9] -pin alu_inst sign_ext_imm[9] -pin fetch_inst imm_gen[9] -pin immgen_inst imm_gen[9]
load net ins[0] -attr @rip ins[0] -pin alu_control_inst ins[0] -pin immgen_inst ins[0] -pin instr_mem_inst ins[0] -pin main_control_inst opcode[0]
load net ins[10] -attr @rip ins[10] -pin alu_control_inst ins[10] -pin immgen_inst ins[10] -pin instr_mem_inst ins[10] -pin regfile_inst rd[3]
load net ins[11] -attr @rip ins[11] -pin alu_control_inst ins[11] -pin immgen_inst ins[11] -pin instr_mem_inst ins[11] -pin regfile_inst rd[4]
load net ins[12] -attr @rip ins[12] -pin alu_control_inst ins[12] -pin immgen_inst ins[12] -pin instr_mem_inst ins[12]
load net ins[13] -attr @rip ins[13] -pin alu_control_inst ins[13] -pin immgen_inst ins[13] -pin instr_mem_inst ins[13]
load net ins[14] -attr @rip ins[14] -pin alu_control_inst ins[14] -pin immgen_inst ins[14] -pin instr_mem_inst ins[14]
load net ins[15] -attr @rip ins[15] -pin alu_control_inst ins[15] -pin immgen_inst ins[15] -pin instr_mem_inst ins[15] -pin regfile_inst rs1[0]
load net ins[16] -attr @rip ins[16] -pin alu_control_inst ins[16] -pin immgen_inst ins[16] -pin instr_mem_inst ins[16] -pin regfile_inst rs1[1]
load net ins[17] -attr @rip ins[17] -pin alu_control_inst ins[17] -pin immgen_inst ins[17] -pin instr_mem_inst ins[17] -pin regfile_inst rs1[2]
load net ins[18] -attr @rip ins[18] -pin alu_control_inst ins[18] -pin immgen_inst ins[18] -pin instr_mem_inst ins[18] -pin regfile_inst rs1[3]
load net ins[19] -attr @rip ins[19] -pin alu_control_inst ins[19] -pin immgen_inst ins[19] -pin instr_mem_inst ins[19] -pin regfile_inst rs1[4]
load net ins[1] -attr @rip ins[1] -pin alu_control_inst ins[1] -pin immgen_inst ins[1] -pin instr_mem_inst ins[1] -pin main_control_inst opcode[1]
load net ins[20] -attr @rip ins[20] -pin alu_control_inst ins[20] -pin immgen_inst ins[20] -pin instr_mem_inst ins[20] -pin regfile_inst rs2[0]
load net ins[21] -attr @rip ins[21] -pin alu_control_inst ins[21] -pin immgen_inst ins[21] -pin instr_mem_inst ins[21] -pin regfile_inst rs2[1]
load net ins[22] -attr @rip ins[22] -pin alu_control_inst ins[22] -pin immgen_inst ins[22] -pin instr_mem_inst ins[22] -pin regfile_inst rs2[2]
load net ins[23] -attr @rip ins[23] -pin alu_control_inst ins[23] -pin immgen_inst ins[23] -pin instr_mem_inst ins[23] -pin regfile_inst rs2[3]
load net ins[24] -attr @rip ins[24] -pin alu_control_inst ins[24] -pin immgen_inst ins[24] -pin instr_mem_inst ins[24] -pin regfile_inst rs2[4]
load net ins[25] -attr @rip ins[25] -pin alu_control_inst ins[25] -pin immgen_inst ins[25] -pin instr_mem_inst ins[25]
load net ins[26] -attr @rip ins[26] -pin alu_control_inst ins[26] -pin immgen_inst ins[26] -pin instr_mem_inst ins[26]
load net ins[27] -attr @rip ins[27] -pin alu_control_inst ins[27] -pin immgen_inst ins[27] -pin instr_mem_inst ins[27]
load net ins[28] -attr @rip ins[28] -pin alu_control_inst ins[28] -pin immgen_inst ins[28] -pin instr_mem_inst ins[28]
load net ins[29] -attr @rip ins[29] -pin alu_control_inst ins[29] -pin immgen_inst ins[29] -pin instr_mem_inst ins[29]
load net ins[2] -attr @rip ins[2] -pin alu_control_inst ins[2] -pin immgen_inst ins[2] -pin instr_mem_inst ins[2] -pin main_control_inst opcode[2]
load net ins[30] -attr @rip ins[30] -pin alu_control_inst ins[30] -pin immgen_inst ins[30] -pin instr_mem_inst ins[30]
load net ins[31] -attr @rip ins[31] -pin alu_control_inst ins[31] -pin immgen_inst ins[31] -pin instr_mem_inst ins[31]
load net ins[3] -attr @rip ins[3] -pin alu_control_inst ins[3] -pin immgen_inst ins[3] -pin instr_mem_inst ins[3] -pin main_control_inst opcode[3]
load net ins[4] -attr @rip ins[4] -pin alu_control_inst ins[4] -pin immgen_inst ins[4] -pin instr_mem_inst ins[4] -pin main_control_inst opcode[4]
load net ins[5] -attr @rip ins[5] -pin alu_control_inst ins[5] -pin immgen_inst ins[5] -pin instr_mem_inst ins[5] -pin main_control_inst opcode[5]
load net ins[6] -attr @rip ins[6] -pin alu_control_inst ins[6] -pin immgen_inst ins[6] -pin instr_mem_inst ins[6] -pin main_control_inst opcode[6]
load net ins[7] -attr @rip ins[7] -pin alu_control_inst ins[7] -pin immgen_inst ins[7] -pin instr_mem_inst ins[7] -pin regfile_inst rd[0]
load net ins[8] -attr @rip ins[8] -pin alu_control_inst ins[8] -pin immgen_inst ins[8] -pin instr_mem_inst ins[8] -pin regfile_inst rd[1]
load net ins[9] -attr @rip ins[9] -pin alu_control_inst ins[9] -pin immgen_inst ins[9] -pin instr_mem_inst ins[9] -pin regfile_inst rd[2]
load net ins_sel[0] -attr @rip imm_sel[0] -pin immgen_inst ins_sel[0] -pin main_control_inst imm_sel[0]
load net ins_sel[1] -attr @rip imm_sel[1] -pin immgen_inst ins_sel[1] -pin main_control_inst imm_sel[1]
load net is_branch -pin fetch_inst is_branch -pin main_control_inst is_branch
netloc is_branch 1 4 4 3890 30 NJ 30 NJ 30 6600
load net is_jump -pin fetch_inst is_jump -pin main_control_inst is_jump
netloc is_jump 1 4 4 3890 478 5200J 328 5880J 658 6680
load net is_zero -pin alu_inst is_zero -pin fetch_inst is_zero
netloc is_zero 1 4 1 3710 228n
load net oper2_sel -pin alu_inst op2_sel -pin main_control_inst oper2_sel
netloc oper2_sel 1 3 5 2430 518 3750J 498 5220J 348 5860J 678 6640
load net pc_plus4[0] -attr @rip pc_plus4[0] -pin fetch_inst pc_plus4[0] -pin wr_back_inst pc_plus4[0]
load net pc_plus4[10] -attr @rip pc_plus4[10] -pin fetch_inst pc_plus4[10] -pin wr_back_inst pc_plus4[10]
load net pc_plus4[11] -attr @rip pc_plus4[11] -pin fetch_inst pc_plus4[11] -pin wr_back_inst pc_plus4[11]
load net pc_plus4[12] -attr @rip pc_plus4[12] -pin fetch_inst pc_plus4[12] -pin wr_back_inst pc_plus4[12]
load net pc_plus4[13] -attr @rip pc_plus4[13] -pin fetch_inst pc_plus4[13] -pin wr_back_inst pc_plus4[13]
load net pc_plus4[14] -attr @rip pc_plus4[14] -pin fetch_inst pc_plus4[14] -pin wr_back_inst pc_plus4[14]
load net pc_plus4[15] -attr @rip pc_plus4[15] -pin fetch_inst pc_plus4[15] -pin wr_back_inst pc_plus4[15]
load net pc_plus4[16] -attr @rip pc_plus4[16] -pin fetch_inst pc_plus4[16] -pin wr_back_inst pc_plus4[16]
load net pc_plus4[17] -attr @rip pc_plus4[17] -pin fetch_inst pc_plus4[17] -pin wr_back_inst pc_plus4[17]
load net pc_plus4[18] -attr @rip pc_plus4[18] -pin fetch_inst pc_plus4[18] -pin wr_back_inst pc_plus4[18]
load net pc_plus4[19] -attr @rip pc_plus4[19] -pin fetch_inst pc_plus4[19] -pin wr_back_inst pc_plus4[19]
load net pc_plus4[1] -attr @rip pc_plus4[1] -pin fetch_inst pc_plus4[1] -pin wr_back_inst pc_plus4[1]
load net pc_plus4[20] -attr @rip pc_plus4[20] -pin fetch_inst pc_plus4[20] -pin wr_back_inst pc_plus4[20]
load net pc_plus4[21] -attr @rip pc_plus4[21] -pin fetch_inst pc_plus4[21] -pin wr_back_inst pc_plus4[21]
load net pc_plus4[22] -attr @rip pc_plus4[22] -pin fetch_inst pc_plus4[22] -pin wr_back_inst pc_plus4[22]
load net pc_plus4[23] -attr @rip pc_plus4[23] -pin fetch_inst pc_plus4[23] -pin wr_back_inst pc_plus4[23]
load net pc_plus4[24] -attr @rip pc_plus4[24] -pin fetch_inst pc_plus4[24] -pin wr_back_inst pc_plus4[24]
load net pc_plus4[25] -attr @rip pc_plus4[25] -pin fetch_inst pc_plus4[25] -pin wr_back_inst pc_plus4[25]
load net pc_plus4[26] -attr @rip pc_plus4[26] -pin fetch_inst pc_plus4[26] -pin wr_back_inst pc_plus4[26]
load net pc_plus4[27] -attr @rip pc_plus4[27] -pin fetch_inst pc_plus4[27] -pin wr_back_inst pc_plus4[27]
load net pc_plus4[28] -attr @rip pc_plus4[28] -pin fetch_inst pc_plus4[28] -pin wr_back_inst pc_plus4[28]
load net pc_plus4[29] -attr @rip pc_plus4[29] -pin fetch_inst pc_plus4[29] -pin wr_back_inst pc_plus4[29]
load net pc_plus4[2] -attr @rip pc_plus4[2] -pin fetch_inst pc_plus4[2] -pin wr_back_inst pc_plus4[2]
load net pc_plus4[30] -attr @rip pc_plus4[30] -pin fetch_inst pc_plus4[30] -pin wr_back_inst pc_plus4[30]
load net pc_plus4[31] -attr @rip pc_plus4[31] -pin fetch_inst pc_plus4[31] -pin wr_back_inst pc_plus4[31]
load net pc_plus4[3] -attr @rip pc_plus4[3] -pin fetch_inst pc_plus4[3] -pin wr_back_inst pc_plus4[3]
load net pc_plus4[4] -attr @rip pc_plus4[4] -pin fetch_inst pc_plus4[4] -pin wr_back_inst pc_plus4[4]
load net pc_plus4[5] -attr @rip pc_plus4[5] -pin fetch_inst pc_plus4[5] -pin wr_back_inst pc_plus4[5]
load net pc_plus4[6] -attr @rip pc_plus4[6] -pin fetch_inst pc_plus4[6] -pin wr_back_inst pc_plus4[6]
load net pc_plus4[7] -attr @rip pc_plus4[7] -pin fetch_inst pc_plus4[7] -pin wr_back_inst pc_plus4[7]
load net pc_plus4[8] -attr @rip pc_plus4[8] -pin fetch_inst pc_plus4[8] -pin wr_back_inst pc_plus4[8]
load net pc_plus4[9] -attr @rip pc_plus4[9] -pin fetch_inst pc_plus4[9] -pin wr_back_inst pc_plus4[9]
load net rst -pin fetch_inst rst -port rst
netloc rst 1 0 5 20J 338 590J 298 1270J 338 2250J 478 3710J
load net wr_data[0] -attr @rip wr_back_out[0] -pin regfile_inst wr_data[0] -pin wr_back_inst wr_back_out[0]
load net wr_data[10] -attr @rip wr_back_out[10] -pin regfile_inst wr_data[10] -pin wr_back_inst wr_back_out[10]
load net wr_data[11] -attr @rip wr_back_out[11] -pin regfile_inst wr_data[11] -pin wr_back_inst wr_back_out[11]
load net wr_data[12] -attr @rip wr_back_out[12] -pin regfile_inst wr_data[12] -pin wr_back_inst wr_back_out[12]
load net wr_data[13] -attr @rip wr_back_out[13] -pin regfile_inst wr_data[13] -pin wr_back_inst wr_back_out[13]
load net wr_data[14] -attr @rip wr_back_out[14] -pin regfile_inst wr_data[14] -pin wr_back_inst wr_back_out[14]
load net wr_data[15] -attr @rip wr_back_out[15] -pin regfile_inst wr_data[15] -pin wr_back_inst wr_back_out[15]
load net wr_data[16] -attr @rip wr_back_out[16] -pin regfile_inst wr_data[16] -pin wr_back_inst wr_back_out[16]
load net wr_data[17] -attr @rip wr_back_out[17] -pin regfile_inst wr_data[17] -pin wr_back_inst wr_back_out[17]
load net wr_data[18] -attr @rip wr_back_out[18] -pin regfile_inst wr_data[18] -pin wr_back_inst wr_back_out[18]
load net wr_data[19] -attr @rip wr_back_out[19] -pin regfile_inst wr_data[19] -pin wr_back_inst wr_back_out[19]
load net wr_data[1] -attr @rip wr_back_out[1] -pin regfile_inst wr_data[1] -pin wr_back_inst wr_back_out[1]
load net wr_data[20] -attr @rip wr_back_out[20] -pin regfile_inst wr_data[20] -pin wr_back_inst wr_back_out[20]
load net wr_data[21] -attr @rip wr_back_out[21] -pin regfile_inst wr_data[21] -pin wr_back_inst wr_back_out[21]
load net wr_data[22] -attr @rip wr_back_out[22] -pin regfile_inst wr_data[22] -pin wr_back_inst wr_back_out[22]
load net wr_data[23] -attr @rip wr_back_out[23] -pin regfile_inst wr_data[23] -pin wr_back_inst wr_back_out[23]
load net wr_data[24] -attr @rip wr_back_out[24] -pin regfile_inst wr_data[24] -pin wr_back_inst wr_back_out[24]
load net wr_data[25] -attr @rip wr_back_out[25] -pin regfile_inst wr_data[25] -pin wr_back_inst wr_back_out[25]
load net wr_data[26] -attr @rip wr_back_out[26] -pin regfile_inst wr_data[26] -pin wr_back_inst wr_back_out[26]
load net wr_data[27] -attr @rip wr_back_out[27] -pin regfile_inst wr_data[27] -pin wr_back_inst wr_back_out[27]
load net wr_data[28] -attr @rip wr_back_out[28] -pin regfile_inst wr_data[28] -pin wr_back_inst wr_back_out[28]
load net wr_data[29] -attr @rip wr_back_out[29] -pin regfile_inst wr_data[29] -pin wr_back_inst wr_back_out[29]
load net wr_data[2] -attr @rip wr_back_out[2] -pin regfile_inst wr_data[2] -pin wr_back_inst wr_back_out[2]
load net wr_data[30] -attr @rip wr_back_out[30] -pin regfile_inst wr_data[30] -pin wr_back_inst wr_back_out[30]
load net wr_data[31] -attr @rip wr_back_out[31] -pin regfile_inst wr_data[31] -pin wr_back_inst wr_back_out[31]
load net wr_data[3] -attr @rip wr_back_out[3] -pin regfile_inst wr_data[3] -pin wr_back_inst wr_back_out[3]
load net wr_data[4] -attr @rip wr_back_out[4] -pin regfile_inst wr_data[4] -pin wr_back_inst wr_back_out[4]
load net wr_data[5] -attr @rip wr_back_out[5] -pin regfile_inst wr_data[5] -pin wr_back_inst wr_back_out[5]
load net wr_data[6] -attr @rip wr_back_out[6] -pin regfile_inst wr_data[6] -pin wr_back_inst wr_back_out[6]
load net wr_data[7] -attr @rip wr_back_out[7] -pin regfile_inst wr_data[7] -pin wr_back_inst wr_back_out[7]
load net wr_data[8] -attr @rip wr_back_out[8] -pin regfile_inst wr_data[8] -pin wr_back_inst wr_back_out[8]
load net wr_data[9] -attr @rip wr_back_out[9] -pin regfile_inst wr_data[9] -pin wr_back_inst wr_back_out[9]
load net wr_data_mem[0] -attr @rip wr_data_mem[0] -pin data_mem_inst wr_data_mem[0] -pin wr_back_inst wr_data_mem[0]
load net wr_data_mem[10] -attr @rip wr_data_mem[10] -pin data_mem_inst wr_data_mem[10] -pin wr_back_inst wr_data_mem[10]
load net wr_data_mem[11] -attr @rip wr_data_mem[11] -pin data_mem_inst wr_data_mem[11] -pin wr_back_inst wr_data_mem[11]
load net wr_data_mem[12] -attr @rip wr_data_mem[12] -pin data_mem_inst wr_data_mem[12] -pin wr_back_inst wr_data_mem[12]
load net wr_data_mem[13] -attr @rip wr_data_mem[13] -pin data_mem_inst wr_data_mem[13] -pin wr_back_inst wr_data_mem[13]
load net wr_data_mem[14] -attr @rip wr_data_mem[14] -pin data_mem_inst wr_data_mem[14] -pin wr_back_inst wr_data_mem[14]
load net wr_data_mem[15] -attr @rip wr_data_mem[15] -pin data_mem_inst wr_data_mem[15] -pin wr_back_inst wr_data_mem[15]
load net wr_data_mem[16] -attr @rip wr_data_mem[16] -pin data_mem_inst wr_data_mem[16] -pin wr_back_inst wr_data_mem[16]
load net wr_data_mem[17] -attr @rip wr_data_mem[17] -pin data_mem_inst wr_data_mem[17] -pin wr_back_inst wr_data_mem[17]
load net wr_data_mem[18] -attr @rip wr_data_mem[18] -pin data_mem_inst wr_data_mem[18] -pin wr_back_inst wr_data_mem[18]
load net wr_data_mem[19] -attr @rip wr_data_mem[19] -pin data_mem_inst wr_data_mem[19] -pin wr_back_inst wr_data_mem[19]
load net wr_data_mem[1] -attr @rip wr_data_mem[1] -pin data_mem_inst wr_data_mem[1] -pin wr_back_inst wr_data_mem[1]
load net wr_data_mem[20] -attr @rip wr_data_mem[20] -pin data_mem_inst wr_data_mem[20] -pin wr_back_inst wr_data_mem[20]
load net wr_data_mem[21] -attr @rip wr_data_mem[21] -pin data_mem_inst wr_data_mem[21] -pin wr_back_inst wr_data_mem[21]
load net wr_data_mem[22] -attr @rip wr_data_mem[22] -pin data_mem_inst wr_data_mem[22] -pin wr_back_inst wr_data_mem[22]
load net wr_data_mem[23] -attr @rip wr_data_mem[23] -pin data_mem_inst wr_data_mem[23] -pin wr_back_inst wr_data_mem[23]
load net wr_data_mem[24] -attr @rip wr_data_mem[24] -pin data_mem_inst wr_data_mem[24] -pin wr_back_inst wr_data_mem[24]
load net wr_data_mem[25] -attr @rip wr_data_mem[25] -pin data_mem_inst wr_data_mem[25] -pin wr_back_inst wr_data_mem[25]
load net wr_data_mem[26] -attr @rip wr_data_mem[26] -pin data_mem_inst wr_data_mem[26] -pin wr_back_inst wr_data_mem[26]
load net wr_data_mem[27] -attr @rip wr_data_mem[27] -pin data_mem_inst wr_data_mem[27] -pin wr_back_inst wr_data_mem[27]
load net wr_data_mem[28] -attr @rip wr_data_mem[28] -pin data_mem_inst wr_data_mem[28] -pin wr_back_inst wr_data_mem[28]
load net wr_data_mem[29] -attr @rip wr_data_mem[29] -pin data_mem_inst wr_data_mem[29] -pin wr_back_inst wr_data_mem[29]
load net wr_data_mem[2] -attr @rip wr_data_mem[2] -pin data_mem_inst wr_data_mem[2] -pin wr_back_inst wr_data_mem[2]
load net wr_data_mem[30] -attr @rip wr_data_mem[30] -pin data_mem_inst wr_data_mem[30] -pin wr_back_inst wr_data_mem[30]
load net wr_data_mem[31] -attr @rip wr_data_mem[31] -pin data_mem_inst wr_data_mem[31] -pin wr_back_inst wr_data_mem[31]
load net wr_data_mem[3] -attr @rip wr_data_mem[3] -pin data_mem_inst wr_data_mem[3] -pin wr_back_inst wr_data_mem[3]
load net wr_data_mem[4] -attr @rip wr_data_mem[4] -pin data_mem_inst wr_data_mem[4] -pin wr_back_inst wr_data_mem[4]
load net wr_data_mem[5] -attr @rip wr_data_mem[5] -pin data_mem_inst wr_data_mem[5] -pin wr_back_inst wr_data_mem[5]
load net wr_data_mem[6] -attr @rip wr_data_mem[6] -pin data_mem_inst wr_data_mem[6] -pin wr_back_inst wr_data_mem[6]
load net wr_data_mem[7] -attr @rip wr_data_mem[7] -pin data_mem_inst wr_data_mem[7] -pin wr_back_inst wr_data_mem[7]
load net wr_data_mem[8] -attr @rip wr_data_mem[8] -pin data_mem_inst wr_data_mem[8] -pin wr_back_inst wr_data_mem[8]
load net wr_data_mem[9] -attr @rip wr_data_mem[9] -pin data_mem_inst wr_data_mem[9] -pin wr_back_inst wr_data_mem[9]
load net wr_data_sel[0] -attr @rip wr_data_sel[0] -pin main_control_inst wr_data_sel[0] -pin wr_back_inst wr_data_sel[0]
load net wr_data_sel[1] -attr @rip wr_data_sel[1] -pin main_control_inst wr_data_sel[1] -pin wr_back_inst wr_data_sel[1]
load net wr_en -pin main_control_inst wr_en -pin regfile_inst wr_en
netloc wr_en 1 2 6 1370 686 2390J 698 3670J 678 5320J 528 5740J 858 6660
load net wr_mem_en -pin data_mem_inst wr_mem_en -pin main_control_inst wr_mem_en
netloc wr_mem_en 1 0 8 60 418 570J 378 1210J 418 2290J 558 3790J 538 5260J 388 5800J 718 6600
load net data_mem_inst|R_rs2[0] -attr @rip R_rs2[0] -attr @name R_rs2[0] -hierPin data_mem_inst R_rs2[0] -pin data_mem_inst|data_mem_file_s_reg WD1[0]
load net data_mem_inst|R_rs2[10] -attr @rip R_rs2[10] -attr @name R_rs2[10] -hierPin data_mem_inst R_rs2[10] -pin data_mem_inst|data_mem_file_s_reg WD1[10]
load net data_mem_inst|R_rs2[11] -attr @rip R_rs2[11] -attr @name R_rs2[11] -hierPin data_mem_inst R_rs2[11] -pin data_mem_inst|data_mem_file_s_reg WD1[11]
load net data_mem_inst|R_rs2[12] -attr @rip R_rs2[12] -attr @name R_rs2[12] -hierPin data_mem_inst R_rs2[12] -pin data_mem_inst|data_mem_file_s_reg WD1[12]
load net data_mem_inst|R_rs2[13] -attr @rip R_rs2[13] -attr @name R_rs2[13] -hierPin data_mem_inst R_rs2[13] -pin data_mem_inst|data_mem_file_s_reg WD1[13]
load net data_mem_inst|R_rs2[14] -attr @rip R_rs2[14] -attr @name R_rs2[14] -hierPin data_mem_inst R_rs2[14] -pin data_mem_inst|data_mem_file_s_reg WD1[14]
load net data_mem_inst|R_rs2[15] -attr @rip R_rs2[15] -attr @name R_rs2[15] -hierPin data_mem_inst R_rs2[15] -pin data_mem_inst|data_mem_file_s_reg WD1[15]
load net data_mem_inst|R_rs2[16] -attr @rip R_rs2[16] -attr @name R_rs2[16] -hierPin data_mem_inst R_rs2[16] -pin data_mem_inst|data_mem_file_s_reg WD1[16]
load net data_mem_inst|R_rs2[17] -attr @rip R_rs2[17] -attr @name R_rs2[17] -hierPin data_mem_inst R_rs2[17] -pin data_mem_inst|data_mem_file_s_reg WD1[17]
load net data_mem_inst|R_rs2[18] -attr @rip R_rs2[18] -attr @name R_rs2[18] -hierPin data_mem_inst R_rs2[18] -pin data_mem_inst|data_mem_file_s_reg WD1[18]
load net data_mem_inst|R_rs2[19] -attr @rip R_rs2[19] -attr @name R_rs2[19] -hierPin data_mem_inst R_rs2[19] -pin data_mem_inst|data_mem_file_s_reg WD1[19]
load net data_mem_inst|R_rs2[1] -attr @rip R_rs2[1] -attr @name R_rs2[1] -hierPin data_mem_inst R_rs2[1] -pin data_mem_inst|data_mem_file_s_reg WD1[1]
load net data_mem_inst|R_rs2[20] -attr @rip R_rs2[20] -attr @name R_rs2[20] -hierPin data_mem_inst R_rs2[20] -pin data_mem_inst|data_mem_file_s_reg WD1[20]
load net data_mem_inst|R_rs2[21] -attr @rip R_rs2[21] -attr @name R_rs2[21] -hierPin data_mem_inst R_rs2[21] -pin data_mem_inst|data_mem_file_s_reg WD1[21]
load net data_mem_inst|R_rs2[22] -attr @rip R_rs2[22] -attr @name R_rs2[22] -hierPin data_mem_inst R_rs2[22] -pin data_mem_inst|data_mem_file_s_reg WD1[22]
load net data_mem_inst|R_rs2[23] -attr @rip R_rs2[23] -attr @name R_rs2[23] -hierPin data_mem_inst R_rs2[23] -pin data_mem_inst|data_mem_file_s_reg WD1[23]
load net data_mem_inst|R_rs2[24] -attr @rip R_rs2[24] -attr @name R_rs2[24] -hierPin data_mem_inst R_rs2[24] -pin data_mem_inst|data_mem_file_s_reg WD1[24]
load net data_mem_inst|R_rs2[25] -attr @rip R_rs2[25] -attr @name R_rs2[25] -hierPin data_mem_inst R_rs2[25] -pin data_mem_inst|data_mem_file_s_reg WD1[25]
load net data_mem_inst|R_rs2[26] -attr @rip R_rs2[26] -attr @name R_rs2[26] -hierPin data_mem_inst R_rs2[26] -pin data_mem_inst|data_mem_file_s_reg WD1[26]
load net data_mem_inst|R_rs2[27] -attr @rip R_rs2[27] -attr @name R_rs2[27] -hierPin data_mem_inst R_rs2[27] -pin data_mem_inst|data_mem_file_s_reg WD1[27]
load net data_mem_inst|R_rs2[28] -attr @rip R_rs2[28] -attr @name R_rs2[28] -hierPin data_mem_inst R_rs2[28] -pin data_mem_inst|data_mem_file_s_reg WD1[28]
load net data_mem_inst|R_rs2[29] -attr @rip R_rs2[29] -attr @name R_rs2[29] -hierPin data_mem_inst R_rs2[29] -pin data_mem_inst|data_mem_file_s_reg WD1[29]
load net data_mem_inst|R_rs2[2] -attr @rip R_rs2[2] -attr @name R_rs2[2] -hierPin data_mem_inst R_rs2[2] -pin data_mem_inst|data_mem_file_s_reg WD1[2]
load net data_mem_inst|R_rs2[30] -attr @rip R_rs2[30] -attr @name R_rs2[30] -hierPin data_mem_inst R_rs2[30] -pin data_mem_inst|data_mem_file_s_reg WD1[30]
load net data_mem_inst|R_rs2[31] -attr @rip R_rs2[31] -attr @name R_rs2[31] -hierPin data_mem_inst R_rs2[31] -pin data_mem_inst|data_mem_file_s_reg WD1[31]
load net data_mem_inst|R_rs2[3] -attr @rip R_rs2[3] -attr @name R_rs2[3] -hierPin data_mem_inst R_rs2[3] -pin data_mem_inst|data_mem_file_s_reg WD1[3]
load net data_mem_inst|R_rs2[4] -attr @rip R_rs2[4] -attr @name R_rs2[4] -hierPin data_mem_inst R_rs2[4] -pin data_mem_inst|data_mem_file_s_reg WD1[4]
load net data_mem_inst|R_rs2[5] -attr @rip R_rs2[5] -attr @name R_rs2[5] -hierPin data_mem_inst R_rs2[5] -pin data_mem_inst|data_mem_file_s_reg WD1[5]
load net data_mem_inst|R_rs2[6] -attr @rip R_rs2[6] -attr @name R_rs2[6] -hierPin data_mem_inst R_rs2[6] -pin data_mem_inst|data_mem_file_s_reg WD1[6]
load net data_mem_inst|R_rs2[7] -attr @rip R_rs2[7] -attr @name R_rs2[7] -hierPin data_mem_inst R_rs2[7] -pin data_mem_inst|data_mem_file_s_reg WD1[7]
load net data_mem_inst|R_rs2[8] -attr @rip R_rs2[8] -attr @name R_rs2[8] -hierPin data_mem_inst R_rs2[8] -pin data_mem_inst|data_mem_file_s_reg WD1[8]
load net data_mem_inst|R_rs2[9] -attr @rip R_rs2[9] -attr @name R_rs2[9] -hierPin data_mem_inst R_rs2[9] -pin data_mem_inst|data_mem_file_s_reg WD1[9]
load net data_mem_inst|alu_out[2] -attr @rip alu_out[2] -attr @name alu_out[2] -hierPin data_mem_inst alu_out[2] -pin data_mem_inst|data_mem_file_s_reg RA1[2] -pin data_mem_inst|data_mem_file_s_reg WA1[2]
load net data_mem_inst|alu_out[3] -attr @rip alu_out[3] -attr @name alu_out[3] -hierPin data_mem_inst alu_out[3] -pin data_mem_inst|data_mem_file_s_reg RA1[3] -pin data_mem_inst|data_mem_file_s_reg WA1[3]
load net data_mem_inst|alu_out[4] -attr @rip alu_out[4] -attr @name alu_out[4] -hierPin data_mem_inst alu_out[4] -pin data_mem_inst|data_mem_file_s_reg RA1[4] -pin data_mem_inst|data_mem_file_s_reg WA1[4]
load net data_mem_inst|alu_out[5] -attr @rip alu_out[5] -attr @name alu_out[5] -hierPin data_mem_inst alu_out[5] -pin data_mem_inst|data_mem_file_s_reg RA1[5] -pin data_mem_inst|data_mem_file_s_reg WA1[5]
load net data_mem_inst|alu_out[6] -attr @rip alu_out[6] -attr @name alu_out[6] -hierPin data_mem_inst alu_out[6] -pin data_mem_inst|data_mem_file_s_reg RA1[6] -pin data_mem_inst|data_mem_file_s_reg WA1[6]
load net data_mem_inst|alu_out[7] -attr @rip alu_out[7] -attr @name alu_out[7] -hierPin data_mem_inst alu_out[7] -pin data_mem_inst|data_mem_file_s_reg RA1[7] -pin data_mem_inst|data_mem_file_s_reg WA1[7]
load net data_mem_inst|alu_out[8] -attr @rip alu_out[8] -attr @name alu_out[8] -hierPin data_mem_inst alu_out[8] -pin data_mem_inst|data_mem_file_s_reg RA1[8] -pin data_mem_inst|data_mem_file_s_reg WA1[8]
load net data_mem_inst|alu_out[9] -attr @rip alu_out[9] -attr @name alu_out[9] -hierPin data_mem_inst alu_out[9] -pin data_mem_inst|data_mem_file_s_reg RA1[9] -pin data_mem_inst|data_mem_file_s_reg WA1[9]
load net data_mem_inst|clk -attr @name clk -hierPin data_mem_inst clk -pin data_mem_inst|data_mem_file_s_reg WCLK
netloc data_mem_inst|clk 1 0 1 N 138
load net data_mem_inst|wr_data_mem[0] -attr @rip RO1[0] -attr @name wr_data_mem[0] -hierPin data_mem_inst wr_data_mem[0] -pin data_mem_inst|data_mem_file_s_reg RO1[0]
load net data_mem_inst|wr_data_mem[10] -attr @rip RO1[10] -attr @name wr_data_mem[10] -hierPin data_mem_inst wr_data_mem[10] -pin data_mem_inst|data_mem_file_s_reg RO1[10]
load net data_mem_inst|wr_data_mem[11] -attr @rip RO1[11] -attr @name wr_data_mem[11] -hierPin data_mem_inst wr_data_mem[11] -pin data_mem_inst|data_mem_file_s_reg RO1[11]
load net data_mem_inst|wr_data_mem[12] -attr @rip RO1[12] -attr @name wr_data_mem[12] -hierPin data_mem_inst wr_data_mem[12] -pin data_mem_inst|data_mem_file_s_reg RO1[12]
load net data_mem_inst|wr_data_mem[13] -attr @rip RO1[13] -attr @name wr_data_mem[13] -hierPin data_mem_inst wr_data_mem[13] -pin data_mem_inst|data_mem_file_s_reg RO1[13]
load net data_mem_inst|wr_data_mem[14] -attr @rip RO1[14] -attr @name wr_data_mem[14] -hierPin data_mem_inst wr_data_mem[14] -pin data_mem_inst|data_mem_file_s_reg RO1[14]
load net data_mem_inst|wr_data_mem[15] -attr @rip RO1[15] -attr @name wr_data_mem[15] -hierPin data_mem_inst wr_data_mem[15] -pin data_mem_inst|data_mem_file_s_reg RO1[15]
load net data_mem_inst|wr_data_mem[16] -attr @rip RO1[16] -attr @name wr_data_mem[16] -hierPin data_mem_inst wr_data_mem[16] -pin data_mem_inst|data_mem_file_s_reg RO1[16]
load net data_mem_inst|wr_data_mem[17] -attr @rip RO1[17] -attr @name wr_data_mem[17] -hierPin data_mem_inst wr_data_mem[17] -pin data_mem_inst|data_mem_file_s_reg RO1[17]
load net data_mem_inst|wr_data_mem[18] -attr @rip RO1[18] -attr @name wr_data_mem[18] -hierPin data_mem_inst wr_data_mem[18] -pin data_mem_inst|data_mem_file_s_reg RO1[18]
load net data_mem_inst|wr_data_mem[19] -attr @rip RO1[19] -attr @name wr_data_mem[19] -hierPin data_mem_inst wr_data_mem[19] -pin data_mem_inst|data_mem_file_s_reg RO1[19]
load net data_mem_inst|wr_data_mem[1] -attr @rip RO1[1] -attr @name wr_data_mem[1] -hierPin data_mem_inst wr_data_mem[1] -pin data_mem_inst|data_mem_file_s_reg RO1[1]
load net data_mem_inst|wr_data_mem[20] -attr @rip RO1[20] -attr @name wr_data_mem[20] -hierPin data_mem_inst wr_data_mem[20] -pin data_mem_inst|data_mem_file_s_reg RO1[20]
load net data_mem_inst|wr_data_mem[21] -attr @rip RO1[21] -attr @name wr_data_mem[21] -hierPin data_mem_inst wr_data_mem[21] -pin data_mem_inst|data_mem_file_s_reg RO1[21]
load net data_mem_inst|wr_data_mem[22] -attr @rip RO1[22] -attr @name wr_data_mem[22] -hierPin data_mem_inst wr_data_mem[22] -pin data_mem_inst|data_mem_file_s_reg RO1[22]
load net data_mem_inst|wr_data_mem[23] -attr @rip RO1[23] -attr @name wr_data_mem[23] -hierPin data_mem_inst wr_data_mem[23] -pin data_mem_inst|data_mem_file_s_reg RO1[23]
load net data_mem_inst|wr_data_mem[24] -attr @rip RO1[24] -attr @name wr_data_mem[24] -hierPin data_mem_inst wr_data_mem[24] -pin data_mem_inst|data_mem_file_s_reg RO1[24]
load net data_mem_inst|wr_data_mem[25] -attr @rip RO1[25] -attr @name wr_data_mem[25] -hierPin data_mem_inst wr_data_mem[25] -pin data_mem_inst|data_mem_file_s_reg RO1[25]
load net data_mem_inst|wr_data_mem[26] -attr @rip RO1[26] -attr @name wr_data_mem[26] -hierPin data_mem_inst wr_data_mem[26] -pin data_mem_inst|data_mem_file_s_reg RO1[26]
load net data_mem_inst|wr_data_mem[27] -attr @rip RO1[27] -attr @name wr_data_mem[27] -hierPin data_mem_inst wr_data_mem[27] -pin data_mem_inst|data_mem_file_s_reg RO1[27]
load net data_mem_inst|wr_data_mem[28] -attr @rip RO1[28] -attr @name wr_data_mem[28] -hierPin data_mem_inst wr_data_mem[28] -pin data_mem_inst|data_mem_file_s_reg RO1[28]
load net data_mem_inst|wr_data_mem[29] -attr @rip RO1[29] -attr @name wr_data_mem[29] -hierPin data_mem_inst wr_data_mem[29] -pin data_mem_inst|data_mem_file_s_reg RO1[29]
load net data_mem_inst|wr_data_mem[2] -attr @rip RO1[2] -attr @name wr_data_mem[2] -hierPin data_mem_inst wr_data_mem[2] -pin data_mem_inst|data_mem_file_s_reg RO1[2]
load net data_mem_inst|wr_data_mem[30] -attr @rip RO1[30] -attr @name wr_data_mem[30] -hierPin data_mem_inst wr_data_mem[30] -pin data_mem_inst|data_mem_file_s_reg RO1[30]
load net data_mem_inst|wr_data_mem[31] -attr @rip RO1[31] -attr @name wr_data_mem[31] -hierPin data_mem_inst wr_data_mem[31] -pin data_mem_inst|data_mem_file_s_reg RO1[31]
load net data_mem_inst|wr_data_mem[3] -attr @rip RO1[3] -attr @name wr_data_mem[3] -hierPin data_mem_inst wr_data_mem[3] -pin data_mem_inst|data_mem_file_s_reg RO1[3]
load net data_mem_inst|wr_data_mem[4] -attr @rip RO1[4] -attr @name wr_data_mem[4] -hierPin data_mem_inst wr_data_mem[4] -pin data_mem_inst|data_mem_file_s_reg RO1[4]
load net data_mem_inst|wr_data_mem[5] -attr @rip RO1[5] -attr @name wr_data_mem[5] -hierPin data_mem_inst wr_data_mem[5] -pin data_mem_inst|data_mem_file_s_reg RO1[5]
load net data_mem_inst|wr_data_mem[6] -attr @rip RO1[6] -attr @name wr_data_mem[6] -hierPin data_mem_inst wr_data_mem[6] -pin data_mem_inst|data_mem_file_s_reg RO1[6]
load net data_mem_inst|wr_data_mem[7] -attr @rip RO1[7] -attr @name wr_data_mem[7] -hierPin data_mem_inst wr_data_mem[7] -pin data_mem_inst|data_mem_file_s_reg RO1[7]
load net data_mem_inst|wr_data_mem[8] -attr @rip RO1[8] -attr @name wr_data_mem[8] -hierPin data_mem_inst wr_data_mem[8] -pin data_mem_inst|data_mem_file_s_reg RO1[8]
load net data_mem_inst|wr_data_mem[9] -attr @rip RO1[9] -attr @name wr_data_mem[9] -hierPin data_mem_inst wr_data_mem[9] -pin data_mem_inst|data_mem_file_s_reg RO1[9]
load net data_mem_inst|wr_mem_en -attr @name wr_mem_en -hierPin data_mem_inst wr_mem_en -pin data_mem_inst|data_mem_file_s_reg WE1
netloc data_mem_inst|wr_mem_en 1 0 1 N 158
load net fetch_inst|<const0> -ground -attr @name <const0> -pin fetch_inst|plusOp_i I1[1] -pin fetch_inst|plusOp_i I1[0]
load net fetch_inst|<const1> -power -attr @rip(#000000) 2 -attr @name <const1> -pin fetch_inst|plusOp_i I1[2]
load net fetch_inst|clk -attr @name clk -hierPin fetch_inst clk -pin fetch_inst|curr_pc_s_reg[31:0] C
netloc fetch_inst|clk 1 0 4 NJ 178 NJ 178 NJ 178 N
load net fetch_inst|curr_pc[0] -attr @rip(#000000) 0 -attr @name curr_pc[0] -hierPin fetch_inst curr_pc[0] -pin fetch_inst|curr_pc_s_reg[31:0] Q[0] -pin fetch_inst|new_pc0_i I0[0] -pin fetch_inst|plusOp_i I0[0]
load net fetch_inst|curr_pc[10] -attr @rip(#000000) 10 -attr @name curr_pc[10] -hierPin fetch_inst curr_pc[10] -pin fetch_inst|curr_pc_s_reg[31:0] Q[10] -pin fetch_inst|new_pc0_i I0[10] -pin fetch_inst|plusOp_i I0[10]
load net fetch_inst|curr_pc[11] -attr @rip(#000000) 11 -attr @name curr_pc[11] -hierPin fetch_inst curr_pc[11] -pin fetch_inst|curr_pc_s_reg[31:0] Q[11] -pin fetch_inst|new_pc0_i I0[11] -pin fetch_inst|plusOp_i I0[11]
load net fetch_inst|curr_pc[12] -attr @rip(#000000) 12 -attr @name curr_pc[12] -hierPin fetch_inst curr_pc[12] -pin fetch_inst|curr_pc_s_reg[31:0] Q[12] -pin fetch_inst|new_pc0_i I0[12] -pin fetch_inst|plusOp_i I0[12]
load net fetch_inst|curr_pc[13] -attr @rip(#000000) 13 -attr @name curr_pc[13] -hierPin fetch_inst curr_pc[13] -pin fetch_inst|curr_pc_s_reg[31:0] Q[13] -pin fetch_inst|new_pc0_i I0[13] -pin fetch_inst|plusOp_i I0[13]
load net fetch_inst|curr_pc[14] -attr @rip(#000000) 14 -attr @name curr_pc[14] -hierPin fetch_inst curr_pc[14] -pin fetch_inst|curr_pc_s_reg[31:0] Q[14] -pin fetch_inst|new_pc0_i I0[14] -pin fetch_inst|plusOp_i I0[14]
load net fetch_inst|curr_pc[15] -attr @rip(#000000) 15 -attr @name curr_pc[15] -hierPin fetch_inst curr_pc[15] -pin fetch_inst|curr_pc_s_reg[31:0] Q[15] -pin fetch_inst|new_pc0_i I0[15] -pin fetch_inst|plusOp_i I0[15]
load net fetch_inst|curr_pc[16] -attr @rip(#000000) 16 -attr @name curr_pc[16] -hierPin fetch_inst curr_pc[16] -pin fetch_inst|curr_pc_s_reg[31:0] Q[16] -pin fetch_inst|new_pc0_i I0[16] -pin fetch_inst|plusOp_i I0[16]
load net fetch_inst|curr_pc[17] -attr @rip(#000000) 17 -attr @name curr_pc[17] -hierPin fetch_inst curr_pc[17] -pin fetch_inst|curr_pc_s_reg[31:0] Q[17] -pin fetch_inst|new_pc0_i I0[17] -pin fetch_inst|plusOp_i I0[17]
load net fetch_inst|curr_pc[18] -attr @rip(#000000) 18 -attr @name curr_pc[18] -hierPin fetch_inst curr_pc[18] -pin fetch_inst|curr_pc_s_reg[31:0] Q[18] -pin fetch_inst|new_pc0_i I0[18] -pin fetch_inst|plusOp_i I0[18]
load net fetch_inst|curr_pc[19] -attr @rip(#000000) 19 -attr @name curr_pc[19] -hierPin fetch_inst curr_pc[19] -pin fetch_inst|curr_pc_s_reg[31:0] Q[19] -pin fetch_inst|new_pc0_i I0[19] -pin fetch_inst|plusOp_i I0[19]
load net fetch_inst|curr_pc[1] -attr @rip(#000000) 1 -attr @name curr_pc[1] -hierPin fetch_inst curr_pc[1] -pin fetch_inst|curr_pc_s_reg[31:0] Q[1] -pin fetch_inst|new_pc0_i I0[1] -pin fetch_inst|plusOp_i I0[1]
load net fetch_inst|curr_pc[20] -attr @rip(#000000) 20 -attr @name curr_pc[20] -hierPin fetch_inst curr_pc[20] -pin fetch_inst|curr_pc_s_reg[31:0] Q[20] -pin fetch_inst|new_pc0_i I0[20] -pin fetch_inst|plusOp_i I0[20]
load net fetch_inst|curr_pc[21] -attr @rip(#000000) 21 -attr @name curr_pc[21] -hierPin fetch_inst curr_pc[21] -pin fetch_inst|curr_pc_s_reg[31:0] Q[21] -pin fetch_inst|new_pc0_i I0[21] -pin fetch_inst|plusOp_i I0[21]
load net fetch_inst|curr_pc[22] -attr @rip(#000000) 22 -attr @name curr_pc[22] -hierPin fetch_inst curr_pc[22] -pin fetch_inst|curr_pc_s_reg[31:0] Q[22] -pin fetch_inst|new_pc0_i I0[22] -pin fetch_inst|plusOp_i I0[22]
load net fetch_inst|curr_pc[23] -attr @rip(#000000) 23 -attr @name curr_pc[23] -hierPin fetch_inst curr_pc[23] -pin fetch_inst|curr_pc_s_reg[31:0] Q[23] -pin fetch_inst|new_pc0_i I0[23] -pin fetch_inst|plusOp_i I0[23]
load net fetch_inst|curr_pc[24] -attr @rip(#000000) 24 -attr @name curr_pc[24] -hierPin fetch_inst curr_pc[24] -pin fetch_inst|curr_pc_s_reg[31:0] Q[24] -pin fetch_inst|new_pc0_i I0[24] -pin fetch_inst|plusOp_i I0[24]
load net fetch_inst|curr_pc[25] -attr @rip(#000000) 25 -attr @name curr_pc[25] -hierPin fetch_inst curr_pc[25] -pin fetch_inst|curr_pc_s_reg[31:0] Q[25] -pin fetch_inst|new_pc0_i I0[25] -pin fetch_inst|plusOp_i I0[25]
load net fetch_inst|curr_pc[26] -attr @rip(#000000) 26 -attr @name curr_pc[26] -hierPin fetch_inst curr_pc[26] -pin fetch_inst|curr_pc_s_reg[31:0] Q[26] -pin fetch_inst|new_pc0_i I0[26] -pin fetch_inst|plusOp_i I0[26]
load net fetch_inst|curr_pc[27] -attr @rip(#000000) 27 -attr @name curr_pc[27] -hierPin fetch_inst curr_pc[27] -pin fetch_inst|curr_pc_s_reg[31:0] Q[27] -pin fetch_inst|new_pc0_i I0[27] -pin fetch_inst|plusOp_i I0[27]
load net fetch_inst|curr_pc[28] -attr @rip(#000000) 28 -attr @name curr_pc[28] -hierPin fetch_inst curr_pc[28] -pin fetch_inst|curr_pc_s_reg[31:0] Q[28] -pin fetch_inst|new_pc0_i I0[28] -pin fetch_inst|plusOp_i I0[28]
load net fetch_inst|curr_pc[29] -attr @rip(#000000) 29 -attr @name curr_pc[29] -hierPin fetch_inst curr_pc[29] -pin fetch_inst|curr_pc_s_reg[31:0] Q[29] -pin fetch_inst|new_pc0_i I0[29] -pin fetch_inst|plusOp_i I0[29]
load net fetch_inst|curr_pc[2] -attr @rip(#000000) 2 -attr @name curr_pc[2] -hierPin fetch_inst curr_pc[2] -pin fetch_inst|curr_pc_s_reg[31:0] Q[2] -pin fetch_inst|new_pc0_i I0[2] -pin fetch_inst|plusOp_i I0[2]
load net fetch_inst|curr_pc[30] -attr @rip(#000000) 30 -attr @name curr_pc[30] -hierPin fetch_inst curr_pc[30] -pin fetch_inst|curr_pc_s_reg[31:0] Q[30] -pin fetch_inst|new_pc0_i I0[30] -pin fetch_inst|plusOp_i I0[30]
load net fetch_inst|curr_pc[31] -attr @rip(#000000) 31 -attr @name curr_pc[31] -hierPin fetch_inst curr_pc[31] -pin fetch_inst|curr_pc_s_reg[31:0] Q[31] -pin fetch_inst|new_pc0_i I0[31] -pin fetch_inst|plusOp_i I0[31]
load net fetch_inst|curr_pc[3] -attr @rip(#000000) 3 -attr @name curr_pc[3] -hierPin fetch_inst curr_pc[3] -pin fetch_inst|curr_pc_s_reg[31:0] Q[3] -pin fetch_inst|new_pc0_i I0[3] -pin fetch_inst|plusOp_i I0[3]
load net fetch_inst|curr_pc[4] -attr @rip(#000000) 4 -attr @name curr_pc[4] -hierPin fetch_inst curr_pc[4] -pin fetch_inst|curr_pc_s_reg[31:0] Q[4] -pin fetch_inst|new_pc0_i I0[4] -pin fetch_inst|plusOp_i I0[4]
load net fetch_inst|curr_pc[5] -attr @rip(#000000) 5 -attr @name curr_pc[5] -hierPin fetch_inst curr_pc[5] -pin fetch_inst|curr_pc_s_reg[31:0] Q[5] -pin fetch_inst|new_pc0_i I0[5] -pin fetch_inst|plusOp_i I0[5]
load net fetch_inst|curr_pc[6] -attr @rip(#000000) 6 -attr @name curr_pc[6] -hierPin fetch_inst curr_pc[6] -pin fetch_inst|curr_pc_s_reg[31:0] Q[6] -pin fetch_inst|new_pc0_i I0[6] -pin fetch_inst|plusOp_i I0[6]
load net fetch_inst|curr_pc[7] -attr @rip(#000000) 7 -attr @name curr_pc[7] -hierPin fetch_inst curr_pc[7] -pin fetch_inst|curr_pc_s_reg[31:0] Q[7] -pin fetch_inst|new_pc0_i I0[7] -pin fetch_inst|plusOp_i I0[7]
load net fetch_inst|curr_pc[8] -attr @rip(#000000) 8 -attr @name curr_pc[8] -hierPin fetch_inst curr_pc[8] -pin fetch_inst|curr_pc_s_reg[31:0] Q[8] -pin fetch_inst|new_pc0_i I0[8] -pin fetch_inst|plusOp_i I0[8]
load net fetch_inst|curr_pc[9] -attr @rip(#000000) 9 -attr @name curr_pc[9] -hierPin fetch_inst curr_pc[9] -pin fetch_inst|curr_pc_s_reg[31:0] Q[9] -pin fetch_inst|new_pc0_i I0[9] -pin fetch_inst|plusOp_i I0[9]
load net fetch_inst|imm_gen[0] -attr @rip(#000000) imm_gen[0] -attr @name imm_gen[0] -hierPin fetch_inst imm_gen[0] -pin fetch_inst|new_pc0_i I1[0]
load net fetch_inst|imm_gen[10] -attr @rip(#000000) imm_gen[10] -attr @name imm_gen[10] -hierPin fetch_inst imm_gen[10] -pin fetch_inst|new_pc0_i I1[10]
load net fetch_inst|imm_gen[11] -attr @rip(#000000) imm_gen[11] -attr @name imm_gen[11] -hierPin fetch_inst imm_gen[11] -pin fetch_inst|new_pc0_i I1[11]
load net fetch_inst|imm_gen[12] -attr @rip(#000000) imm_gen[12] -attr @name imm_gen[12] -hierPin fetch_inst imm_gen[12] -pin fetch_inst|new_pc0_i I1[12]
load net fetch_inst|imm_gen[13] -attr @rip(#000000) imm_gen[13] -attr @name imm_gen[13] -hierPin fetch_inst imm_gen[13] -pin fetch_inst|new_pc0_i I1[13]
load net fetch_inst|imm_gen[14] -attr @rip(#000000) imm_gen[14] -attr @name imm_gen[14] -hierPin fetch_inst imm_gen[14] -pin fetch_inst|new_pc0_i I1[14]
load net fetch_inst|imm_gen[15] -attr @rip(#000000) imm_gen[15] -attr @name imm_gen[15] -hierPin fetch_inst imm_gen[15] -pin fetch_inst|new_pc0_i I1[15]
load net fetch_inst|imm_gen[16] -attr @rip(#000000) imm_gen[16] -attr @name imm_gen[16] -hierPin fetch_inst imm_gen[16] -pin fetch_inst|new_pc0_i I1[16]
load net fetch_inst|imm_gen[17] -attr @rip(#000000) imm_gen[17] -attr @name imm_gen[17] -hierPin fetch_inst imm_gen[17] -pin fetch_inst|new_pc0_i I1[17]
load net fetch_inst|imm_gen[18] -attr @rip(#000000) imm_gen[18] -attr @name imm_gen[18] -hierPin fetch_inst imm_gen[18] -pin fetch_inst|new_pc0_i I1[18]
load net fetch_inst|imm_gen[19] -attr @rip(#000000) imm_gen[19] -attr @name imm_gen[19] -hierPin fetch_inst imm_gen[19] -pin fetch_inst|new_pc0_i I1[19]
load net fetch_inst|imm_gen[1] -attr @rip(#000000) imm_gen[1] -attr @name imm_gen[1] -hierPin fetch_inst imm_gen[1] -pin fetch_inst|new_pc0_i I1[1]
load net fetch_inst|imm_gen[20] -attr @rip(#000000) imm_gen[20] -attr @name imm_gen[20] -hierPin fetch_inst imm_gen[20] -pin fetch_inst|new_pc0_i I1[20]
load net fetch_inst|imm_gen[21] -attr @rip(#000000) imm_gen[21] -attr @name imm_gen[21] -hierPin fetch_inst imm_gen[21] -pin fetch_inst|new_pc0_i I1[21]
load net fetch_inst|imm_gen[22] -attr @rip(#000000) imm_gen[22] -attr @name imm_gen[22] -hierPin fetch_inst imm_gen[22] -pin fetch_inst|new_pc0_i I1[22]
load net fetch_inst|imm_gen[23] -attr @rip(#000000) imm_gen[23] -attr @name imm_gen[23] -hierPin fetch_inst imm_gen[23] -pin fetch_inst|new_pc0_i I1[23]
load net fetch_inst|imm_gen[24] -attr @rip(#000000) imm_gen[24] -attr @name imm_gen[24] -hierPin fetch_inst imm_gen[24] -pin fetch_inst|new_pc0_i I1[24]
load net fetch_inst|imm_gen[25] -attr @rip(#000000) imm_gen[25] -attr @name imm_gen[25] -hierPin fetch_inst imm_gen[25] -pin fetch_inst|new_pc0_i I1[25]
load net fetch_inst|imm_gen[26] -attr @rip(#000000) imm_gen[26] -attr @name imm_gen[26] -hierPin fetch_inst imm_gen[26] -pin fetch_inst|new_pc0_i I1[26]
load net fetch_inst|imm_gen[27] -attr @rip(#000000) imm_gen[27] -attr @name imm_gen[27] -hierPin fetch_inst imm_gen[27] -pin fetch_inst|new_pc0_i I1[27]
load net fetch_inst|imm_gen[28] -attr @rip(#000000) imm_gen[28] -attr @name imm_gen[28] -hierPin fetch_inst imm_gen[28] -pin fetch_inst|new_pc0_i I1[28]
load net fetch_inst|imm_gen[29] -attr @rip(#000000) imm_gen[29] -attr @name imm_gen[29] -hierPin fetch_inst imm_gen[29] -pin fetch_inst|new_pc0_i I1[29]
load net fetch_inst|imm_gen[2] -attr @rip(#000000) imm_gen[2] -attr @name imm_gen[2] -hierPin fetch_inst imm_gen[2] -pin fetch_inst|new_pc0_i I1[2]
load net fetch_inst|imm_gen[30] -attr @rip(#000000) imm_gen[30] -attr @name imm_gen[30] -hierPin fetch_inst imm_gen[30] -pin fetch_inst|new_pc0_i I1[30]
load net fetch_inst|imm_gen[31] -attr @rip(#000000) imm_gen[31] -attr @name imm_gen[31] -hierPin fetch_inst imm_gen[31] -pin fetch_inst|new_pc0_i I1[31]
load net fetch_inst|imm_gen[3] -attr @rip(#000000) imm_gen[3] -attr @name imm_gen[3] -hierPin fetch_inst imm_gen[3] -pin fetch_inst|new_pc0_i I1[3]
load net fetch_inst|imm_gen[4] -attr @rip(#000000) imm_gen[4] -attr @name imm_gen[4] -hierPin fetch_inst imm_gen[4] -pin fetch_inst|new_pc0_i I1[4]
load net fetch_inst|imm_gen[5] -attr @rip(#000000) imm_gen[5] -attr @name imm_gen[5] -hierPin fetch_inst imm_gen[5] -pin fetch_inst|new_pc0_i I1[5]
load net fetch_inst|imm_gen[6] -attr @rip(#000000) imm_gen[6] -attr @name imm_gen[6] -hierPin fetch_inst imm_gen[6] -pin fetch_inst|new_pc0_i I1[6]
load net fetch_inst|imm_gen[7] -attr @rip(#000000) imm_gen[7] -attr @name imm_gen[7] -hierPin fetch_inst imm_gen[7] -pin fetch_inst|new_pc0_i I1[7]
load net fetch_inst|imm_gen[8] -attr @rip(#000000) imm_gen[8] -attr @name imm_gen[8] -hierPin fetch_inst imm_gen[8] -pin fetch_inst|new_pc0_i I1[8]
load net fetch_inst|imm_gen[9] -attr @rip(#000000) imm_gen[9] -attr @name imm_gen[9] -hierPin fetch_inst imm_gen[9] -pin fetch_inst|new_pc0_i I1[9]
load net fetch_inst|is_branch -attr @name is_branch -hierPin fetch_inst is_branch -pin fetch_inst|mux_sel0_i I1
netloc fetch_inst|is_branch 1 0 1 N 338
load net fetch_inst|is_jump -attr @name is_jump -hierPin fetch_inst is_jump -pin fetch_inst|mux_sel_i I1
netloc fetch_inst|is_jump 1 0 2 NJ 378 NJ
load net fetch_inst|is_zero -attr @name is_zero -hierPin fetch_inst is_zero -pin fetch_inst|mux_sel0_i I0
netloc fetch_inst|is_zero 1 0 1 4040 318n
load net fetch_inst|mux_sel -attr @name mux_sel -pin fetch_inst|mux_sel_i O -pin fetch_inst|new_pc_i S
netloc fetch_inst|mux_sel 1 2 1 4420 298n
load net fetch_inst|mux_sel0 -attr @name mux_sel0 -pin fetch_inst|mux_sel0_i O -pin fetch_inst|mux_sel_i I0
netloc fetch_inst|mux_sel0 1 1 1 4200 328n
load net fetch_inst|new_pc0[0] -attr @rip(#000000) O[0] -attr @name new_pc0[0] -pin fetch_inst|new_pc0_i O[0] -pin fetch_inst|new_pc_i I0[0]
load net fetch_inst|new_pc0[10] -attr @rip(#000000) O[10] -attr @name new_pc0[10] -pin fetch_inst|new_pc0_i O[10] -pin fetch_inst|new_pc_i I0[10]
load net fetch_inst|new_pc0[11] -attr @rip(#000000) O[11] -attr @name new_pc0[11] -pin fetch_inst|new_pc0_i O[11] -pin fetch_inst|new_pc_i I0[11]
load net fetch_inst|new_pc0[12] -attr @rip(#000000) O[12] -attr @name new_pc0[12] -pin fetch_inst|new_pc0_i O[12] -pin fetch_inst|new_pc_i I0[12]
load net fetch_inst|new_pc0[13] -attr @rip(#000000) O[13] -attr @name new_pc0[13] -pin fetch_inst|new_pc0_i O[13] -pin fetch_inst|new_pc_i I0[13]
load net fetch_inst|new_pc0[14] -attr @rip(#000000) O[14] -attr @name new_pc0[14] -pin fetch_inst|new_pc0_i O[14] -pin fetch_inst|new_pc_i I0[14]
load net fetch_inst|new_pc0[15] -attr @rip(#000000) O[15] -attr @name new_pc0[15] -pin fetch_inst|new_pc0_i O[15] -pin fetch_inst|new_pc_i I0[15]
load net fetch_inst|new_pc0[16] -attr @rip(#000000) O[16] -attr @name new_pc0[16] -pin fetch_inst|new_pc0_i O[16] -pin fetch_inst|new_pc_i I0[16]
load net fetch_inst|new_pc0[17] -attr @rip(#000000) O[17] -attr @name new_pc0[17] -pin fetch_inst|new_pc0_i O[17] -pin fetch_inst|new_pc_i I0[17]
load net fetch_inst|new_pc0[18] -attr @rip(#000000) O[18] -attr @name new_pc0[18] -pin fetch_inst|new_pc0_i O[18] -pin fetch_inst|new_pc_i I0[18]
load net fetch_inst|new_pc0[19] -attr @rip(#000000) O[19] -attr @name new_pc0[19] -pin fetch_inst|new_pc0_i O[19] -pin fetch_inst|new_pc_i I0[19]
load net fetch_inst|new_pc0[1] -attr @rip(#000000) O[1] -attr @name new_pc0[1] -pin fetch_inst|new_pc0_i O[1] -pin fetch_inst|new_pc_i I0[1]
load net fetch_inst|new_pc0[20] -attr @rip(#000000) O[20] -attr @name new_pc0[20] -pin fetch_inst|new_pc0_i O[20] -pin fetch_inst|new_pc_i I0[20]
load net fetch_inst|new_pc0[21] -attr @rip(#000000) O[21] -attr @name new_pc0[21] -pin fetch_inst|new_pc0_i O[21] -pin fetch_inst|new_pc_i I0[21]
load net fetch_inst|new_pc0[22] -attr @rip(#000000) O[22] -attr @name new_pc0[22] -pin fetch_inst|new_pc0_i O[22] -pin fetch_inst|new_pc_i I0[22]
load net fetch_inst|new_pc0[23] -attr @rip(#000000) O[23] -attr @name new_pc0[23] -pin fetch_inst|new_pc0_i O[23] -pin fetch_inst|new_pc_i I0[23]
load net fetch_inst|new_pc0[24] -attr @rip(#000000) O[24] -attr @name new_pc0[24] -pin fetch_inst|new_pc0_i O[24] -pin fetch_inst|new_pc_i I0[24]
load net fetch_inst|new_pc0[25] -attr @rip(#000000) O[25] -attr @name new_pc0[25] -pin fetch_inst|new_pc0_i O[25] -pin fetch_inst|new_pc_i I0[25]
load net fetch_inst|new_pc0[26] -attr @rip(#000000) O[26] -attr @name new_pc0[26] -pin fetch_inst|new_pc0_i O[26] -pin fetch_inst|new_pc_i I0[26]
load net fetch_inst|new_pc0[27] -attr @rip(#000000) O[27] -attr @name new_pc0[27] -pin fetch_inst|new_pc0_i O[27] -pin fetch_inst|new_pc_i I0[27]
load net fetch_inst|new_pc0[28] -attr @rip(#000000) O[28] -attr @name new_pc0[28] -pin fetch_inst|new_pc0_i O[28] -pin fetch_inst|new_pc_i I0[28]
load net fetch_inst|new_pc0[29] -attr @rip(#000000) O[29] -attr @name new_pc0[29] -pin fetch_inst|new_pc0_i O[29] -pin fetch_inst|new_pc_i I0[29]
load net fetch_inst|new_pc0[2] -attr @rip(#000000) O[2] -attr @name new_pc0[2] -pin fetch_inst|new_pc0_i O[2] -pin fetch_inst|new_pc_i I0[2]
load net fetch_inst|new_pc0[30] -attr @rip(#000000) O[30] -attr @name new_pc0[30] -pin fetch_inst|new_pc0_i O[30] -pin fetch_inst|new_pc_i I0[30]
load net fetch_inst|new_pc0[31] -attr @rip(#000000) O[31] -attr @name new_pc0[31] -pin fetch_inst|new_pc0_i O[31] -pin fetch_inst|new_pc_i I0[31]
load net fetch_inst|new_pc0[3] -attr @rip(#000000) O[3] -attr @name new_pc0[3] -pin fetch_inst|new_pc0_i O[3] -pin fetch_inst|new_pc_i I0[3]
load net fetch_inst|new_pc0[4] -attr @rip(#000000) O[4] -attr @name new_pc0[4] -pin fetch_inst|new_pc0_i O[4] -pin fetch_inst|new_pc_i I0[4]
load net fetch_inst|new_pc0[5] -attr @rip(#000000) O[5] -attr @name new_pc0[5] -pin fetch_inst|new_pc0_i O[5] -pin fetch_inst|new_pc_i I0[5]
load net fetch_inst|new_pc0[6] -attr @rip(#000000) O[6] -attr @name new_pc0[6] -pin fetch_inst|new_pc0_i O[6] -pin fetch_inst|new_pc_i I0[6]
load net fetch_inst|new_pc0[7] -attr @rip(#000000) O[7] -attr @name new_pc0[7] -pin fetch_inst|new_pc0_i O[7] -pin fetch_inst|new_pc_i I0[7]
load net fetch_inst|new_pc0[8] -attr @rip(#000000) O[8] -attr @name new_pc0[8] -pin fetch_inst|new_pc0_i O[8] -pin fetch_inst|new_pc_i I0[8]
load net fetch_inst|new_pc0[9] -attr @rip(#000000) O[9] -attr @name new_pc0[9] -pin fetch_inst|new_pc0_i O[9] -pin fetch_inst|new_pc_i I0[9]
load net fetch_inst|new_pc[0] -attr @rip(#000000) O[0] -attr @name new_pc[0] -pin fetch_inst|curr_pc_s_reg[31:0] D[0] -pin fetch_inst|new_pc_i O[0]
load net fetch_inst|new_pc[10] -attr @rip(#000000) O[10] -attr @name new_pc[10] -pin fetch_inst|curr_pc_s_reg[31:0] D[10] -pin fetch_inst|new_pc_i O[10]
load net fetch_inst|new_pc[11] -attr @rip(#000000) O[11] -attr @name new_pc[11] -pin fetch_inst|curr_pc_s_reg[31:0] D[11] -pin fetch_inst|new_pc_i O[11]
load net fetch_inst|new_pc[12] -attr @rip(#000000) O[12] -attr @name new_pc[12] -pin fetch_inst|curr_pc_s_reg[31:0] D[12] -pin fetch_inst|new_pc_i O[12]
load net fetch_inst|new_pc[13] -attr @rip(#000000) O[13] -attr @name new_pc[13] -pin fetch_inst|curr_pc_s_reg[31:0] D[13] -pin fetch_inst|new_pc_i O[13]
load net fetch_inst|new_pc[14] -attr @rip(#000000) O[14] -attr @name new_pc[14] -pin fetch_inst|curr_pc_s_reg[31:0] D[14] -pin fetch_inst|new_pc_i O[14]
load net fetch_inst|new_pc[15] -attr @rip(#000000) O[15] -attr @name new_pc[15] -pin fetch_inst|curr_pc_s_reg[31:0] D[15] -pin fetch_inst|new_pc_i O[15]
load net fetch_inst|new_pc[16] -attr @rip(#000000) O[16] -attr @name new_pc[16] -pin fetch_inst|curr_pc_s_reg[31:0] D[16] -pin fetch_inst|new_pc_i O[16]
load net fetch_inst|new_pc[17] -attr @rip(#000000) O[17] -attr @name new_pc[17] -pin fetch_inst|curr_pc_s_reg[31:0] D[17] -pin fetch_inst|new_pc_i O[17]
load net fetch_inst|new_pc[18] -attr @rip(#000000) O[18] -attr @name new_pc[18] -pin fetch_inst|curr_pc_s_reg[31:0] D[18] -pin fetch_inst|new_pc_i O[18]
load net fetch_inst|new_pc[19] -attr @rip(#000000) O[19] -attr @name new_pc[19] -pin fetch_inst|curr_pc_s_reg[31:0] D[19] -pin fetch_inst|new_pc_i O[19]
load net fetch_inst|new_pc[1] -attr @rip(#000000) O[1] -attr @name new_pc[1] -pin fetch_inst|curr_pc_s_reg[31:0] D[1] -pin fetch_inst|new_pc_i O[1]
load net fetch_inst|new_pc[20] -attr @rip(#000000) O[20] -attr @name new_pc[20] -pin fetch_inst|curr_pc_s_reg[31:0] D[20] -pin fetch_inst|new_pc_i O[20]
load net fetch_inst|new_pc[21] -attr @rip(#000000) O[21] -attr @name new_pc[21] -pin fetch_inst|curr_pc_s_reg[31:0] D[21] -pin fetch_inst|new_pc_i O[21]
load net fetch_inst|new_pc[22] -attr @rip(#000000) O[22] -attr @name new_pc[22] -pin fetch_inst|curr_pc_s_reg[31:0] D[22] -pin fetch_inst|new_pc_i O[22]
load net fetch_inst|new_pc[23] -attr @rip(#000000) O[23] -attr @name new_pc[23] -pin fetch_inst|curr_pc_s_reg[31:0] D[23] -pin fetch_inst|new_pc_i O[23]
load net fetch_inst|new_pc[24] -attr @rip(#000000) O[24] -attr @name new_pc[24] -pin fetch_inst|curr_pc_s_reg[31:0] D[24] -pin fetch_inst|new_pc_i O[24]
load net fetch_inst|new_pc[25] -attr @rip(#000000) O[25] -attr @name new_pc[25] -pin fetch_inst|curr_pc_s_reg[31:0] D[25] -pin fetch_inst|new_pc_i O[25]
load net fetch_inst|new_pc[26] -attr @rip(#000000) O[26] -attr @name new_pc[26] -pin fetch_inst|curr_pc_s_reg[31:0] D[26] -pin fetch_inst|new_pc_i O[26]
load net fetch_inst|new_pc[27] -attr @rip(#000000) O[27] -attr @name new_pc[27] -pin fetch_inst|curr_pc_s_reg[31:0] D[27] -pin fetch_inst|new_pc_i O[27]
load net fetch_inst|new_pc[28] -attr @rip(#000000) O[28] -attr @name new_pc[28] -pin fetch_inst|curr_pc_s_reg[31:0] D[28] -pin fetch_inst|new_pc_i O[28]
load net fetch_inst|new_pc[29] -attr @rip(#000000) O[29] -attr @name new_pc[29] -pin fetch_inst|curr_pc_s_reg[31:0] D[29] -pin fetch_inst|new_pc_i O[29]
load net fetch_inst|new_pc[2] -attr @rip(#000000) O[2] -attr @name new_pc[2] -pin fetch_inst|curr_pc_s_reg[31:0] D[2] -pin fetch_inst|new_pc_i O[2]
load net fetch_inst|new_pc[30] -attr @rip(#000000) O[30] -attr @name new_pc[30] -pin fetch_inst|curr_pc_s_reg[31:0] D[30] -pin fetch_inst|new_pc_i O[30]
load net fetch_inst|new_pc[31] -attr @rip(#000000) O[31] -attr @name new_pc[31] -pin fetch_inst|curr_pc_s_reg[31:0] D[31] -pin fetch_inst|new_pc_i O[31]
load net fetch_inst|new_pc[3] -attr @rip(#000000) O[3] -attr @name new_pc[3] -pin fetch_inst|curr_pc_s_reg[31:0] D[3] -pin fetch_inst|new_pc_i O[3]
load net fetch_inst|new_pc[4] -attr @rip(#000000) O[4] -attr @name new_pc[4] -pin fetch_inst|curr_pc_s_reg[31:0] D[4] -pin fetch_inst|new_pc_i O[4]
load net fetch_inst|new_pc[5] -attr @rip(#000000) O[5] -attr @name new_pc[5] -pin fetch_inst|curr_pc_s_reg[31:0] D[5] -pin fetch_inst|new_pc_i O[5]
load net fetch_inst|new_pc[6] -attr @rip(#000000) O[6] -attr @name new_pc[6] -pin fetch_inst|curr_pc_s_reg[31:0] D[6] -pin fetch_inst|new_pc_i O[6]
load net fetch_inst|new_pc[7] -attr @rip(#000000) O[7] -attr @name new_pc[7] -pin fetch_inst|curr_pc_s_reg[31:0] D[7] -pin fetch_inst|new_pc_i O[7]
load net fetch_inst|new_pc[8] -attr @rip(#000000) O[8] -attr @name new_pc[8] -pin fetch_inst|curr_pc_s_reg[31:0] D[8] -pin fetch_inst|new_pc_i O[8]
load net fetch_inst|new_pc[9] -attr @rip(#000000) O[9] -attr @name new_pc[9] -pin fetch_inst|curr_pc_s_reg[31:0] D[9] -pin fetch_inst|new_pc_i O[9]
load net fetch_inst|pc_plus4[0] -attr @rip(#000000) O[0] -attr @name pc_plus4[0] -hierPin fetch_inst pc_plus4[0] -pin fetch_inst|new_pc_i I1[0] -pin fetch_inst|plusOp_i O[0]
load net fetch_inst|pc_plus4[10] -attr @rip(#000000) O[10] -attr @name pc_plus4[10] -hierPin fetch_inst pc_plus4[10] -pin fetch_inst|new_pc_i I1[10] -pin fetch_inst|plusOp_i O[10]
load net fetch_inst|pc_plus4[11] -attr @rip(#000000) O[11] -attr @name pc_plus4[11] -hierPin fetch_inst pc_plus4[11] -pin fetch_inst|new_pc_i I1[11] -pin fetch_inst|plusOp_i O[11]
load net fetch_inst|pc_plus4[12] -attr @rip(#000000) O[12] -attr @name pc_plus4[12] -hierPin fetch_inst pc_plus4[12] -pin fetch_inst|new_pc_i I1[12] -pin fetch_inst|plusOp_i O[12]
load net fetch_inst|pc_plus4[13] -attr @rip(#000000) O[13] -attr @name pc_plus4[13] -hierPin fetch_inst pc_plus4[13] -pin fetch_inst|new_pc_i I1[13] -pin fetch_inst|plusOp_i O[13]
load net fetch_inst|pc_plus4[14] -attr @rip(#000000) O[14] -attr @name pc_plus4[14] -hierPin fetch_inst pc_plus4[14] -pin fetch_inst|new_pc_i I1[14] -pin fetch_inst|plusOp_i O[14]
load net fetch_inst|pc_plus4[15] -attr @rip(#000000) O[15] -attr @name pc_plus4[15] -hierPin fetch_inst pc_plus4[15] -pin fetch_inst|new_pc_i I1[15] -pin fetch_inst|plusOp_i O[15]
load net fetch_inst|pc_plus4[16] -attr @rip(#000000) O[16] -attr @name pc_plus4[16] -hierPin fetch_inst pc_plus4[16] -pin fetch_inst|new_pc_i I1[16] -pin fetch_inst|plusOp_i O[16]
load net fetch_inst|pc_plus4[17] -attr @rip(#000000) O[17] -attr @name pc_plus4[17] -hierPin fetch_inst pc_plus4[17] -pin fetch_inst|new_pc_i I1[17] -pin fetch_inst|plusOp_i O[17]
load net fetch_inst|pc_plus4[18] -attr @rip(#000000) O[18] -attr @name pc_plus4[18] -hierPin fetch_inst pc_plus4[18] -pin fetch_inst|new_pc_i I1[18] -pin fetch_inst|plusOp_i O[18]
load net fetch_inst|pc_plus4[19] -attr @rip(#000000) O[19] -attr @name pc_plus4[19] -hierPin fetch_inst pc_plus4[19] -pin fetch_inst|new_pc_i I1[19] -pin fetch_inst|plusOp_i O[19]
load net fetch_inst|pc_plus4[1] -attr @rip(#000000) O[1] -attr @name pc_plus4[1] -hierPin fetch_inst pc_plus4[1] -pin fetch_inst|new_pc_i I1[1] -pin fetch_inst|plusOp_i O[1]
load net fetch_inst|pc_plus4[20] -attr @rip(#000000) O[20] -attr @name pc_plus4[20] -hierPin fetch_inst pc_plus4[20] -pin fetch_inst|new_pc_i I1[20] -pin fetch_inst|plusOp_i O[20]
load net fetch_inst|pc_plus4[21] -attr @rip(#000000) O[21] -attr @name pc_plus4[21] -hierPin fetch_inst pc_plus4[21] -pin fetch_inst|new_pc_i I1[21] -pin fetch_inst|plusOp_i O[21]
load net fetch_inst|pc_plus4[22] -attr @rip(#000000) O[22] -attr @name pc_plus4[22] -hierPin fetch_inst pc_plus4[22] -pin fetch_inst|new_pc_i I1[22] -pin fetch_inst|plusOp_i O[22]
load net fetch_inst|pc_plus4[23] -attr @rip(#000000) O[23] -attr @name pc_plus4[23] -hierPin fetch_inst pc_plus4[23] -pin fetch_inst|new_pc_i I1[23] -pin fetch_inst|plusOp_i O[23]
load net fetch_inst|pc_plus4[24] -attr @rip(#000000) O[24] -attr @name pc_plus4[24] -hierPin fetch_inst pc_plus4[24] -pin fetch_inst|new_pc_i I1[24] -pin fetch_inst|plusOp_i O[24]
load net fetch_inst|pc_plus4[25] -attr @rip(#000000) O[25] -attr @name pc_plus4[25] -hierPin fetch_inst pc_plus4[25] -pin fetch_inst|new_pc_i I1[25] -pin fetch_inst|plusOp_i O[25]
load net fetch_inst|pc_plus4[26] -attr @rip(#000000) O[26] -attr @name pc_plus4[26] -hierPin fetch_inst pc_plus4[26] -pin fetch_inst|new_pc_i I1[26] -pin fetch_inst|plusOp_i O[26]
load net fetch_inst|pc_plus4[27] -attr @rip(#000000) O[27] -attr @name pc_plus4[27] -hierPin fetch_inst pc_plus4[27] -pin fetch_inst|new_pc_i I1[27] -pin fetch_inst|plusOp_i O[27]
load net fetch_inst|pc_plus4[28] -attr @rip(#000000) O[28] -attr @name pc_plus4[28] -hierPin fetch_inst pc_plus4[28] -pin fetch_inst|new_pc_i I1[28] -pin fetch_inst|plusOp_i O[28]
load net fetch_inst|pc_plus4[29] -attr @rip(#000000) O[29] -attr @name pc_plus4[29] -hierPin fetch_inst pc_plus4[29] -pin fetch_inst|new_pc_i I1[29] -pin fetch_inst|plusOp_i O[29]
load net fetch_inst|pc_plus4[2] -attr @rip(#000000) O[2] -attr @name pc_plus4[2] -hierPin fetch_inst pc_plus4[2] -pin fetch_inst|new_pc_i I1[2] -pin fetch_inst|plusOp_i O[2]
load net fetch_inst|pc_plus4[30] -attr @rip(#000000) O[30] -attr @name pc_plus4[30] -hierPin fetch_inst pc_plus4[30] -pin fetch_inst|new_pc_i I1[30] -pin fetch_inst|plusOp_i O[30]
load net fetch_inst|pc_plus4[31] -attr @rip(#000000) O[31] -attr @name pc_plus4[31] -hierPin fetch_inst pc_plus4[31] -pin fetch_inst|new_pc_i I1[31] -pin fetch_inst|plusOp_i O[31]
load net fetch_inst|pc_plus4[3] -attr @rip(#000000) O[3] -attr @name pc_plus4[3] -hierPin fetch_inst pc_plus4[3] -pin fetch_inst|new_pc_i I1[3] -pin fetch_inst|plusOp_i O[3]
load net fetch_inst|pc_plus4[4] -attr @rip(#000000) O[4] -attr @name pc_plus4[4] -hierPin fetch_inst pc_plus4[4] -pin fetch_inst|new_pc_i I1[4] -pin fetch_inst|plusOp_i O[4]
load net fetch_inst|pc_plus4[5] -attr @rip(#000000) O[5] -attr @name pc_plus4[5] -hierPin fetch_inst pc_plus4[5] -pin fetch_inst|new_pc_i I1[5] -pin fetch_inst|plusOp_i O[5]
load net fetch_inst|pc_plus4[6] -attr @rip(#000000) O[6] -attr @name pc_plus4[6] -hierPin fetch_inst pc_plus4[6] -pin fetch_inst|new_pc_i I1[6] -pin fetch_inst|plusOp_i O[6]
load net fetch_inst|pc_plus4[7] -attr @rip(#000000) O[7] -attr @name pc_plus4[7] -hierPin fetch_inst pc_plus4[7] -pin fetch_inst|new_pc_i I1[7] -pin fetch_inst|plusOp_i O[7]
load net fetch_inst|pc_plus4[8] -attr @rip(#000000) O[8] -attr @name pc_plus4[8] -hierPin fetch_inst pc_plus4[8] -pin fetch_inst|new_pc_i I1[8] -pin fetch_inst|plusOp_i O[8]
load net fetch_inst|pc_plus4[9] -attr @rip(#000000) O[9] -attr @name pc_plus4[9] -hierPin fetch_inst pc_plus4[9] -pin fetch_inst|new_pc_i I1[9] -pin fetch_inst|plusOp_i O[9]
load net fetch_inst|rst -attr @name rst -hierPin fetch_inst rst -pin fetch_inst|curr_pc_s_reg[31:0] CLR
netloc fetch_inst|rst 1 0 4 NJ 418 NJ 418 NJ 418 4690
load net regfile_inst|<const0> -ground -attr @name <const0> -pin regfile_inst|RTL_NEQ I1[4] -pin regfile_inst|RTL_NEQ I1[3] -pin regfile_inst|RTL_NEQ I1[2] -pin regfile_inst|RTL_NEQ I1[1] -pin regfile_inst|RTL_NEQ I1[0]
load net regfile_inst|RTL_NEQ_n_0 -attr @name RTL_NEQ_n_0 -pin regfile_inst|RTL_AND I0 -pin regfile_inst|RTL_NEQ O
netloc regfile_inst|RTL_NEQ_n_0 1 1 1 1730 108n
load net regfile_inst|R_rs1[0] -attr @rip RO3[0] -attr @name R_rs1[0] -hierPin regfile_inst R_rs1[0] -pin regfile_inst|reg_file_s_reg RO3[0]
load net regfile_inst|R_rs1[10] -attr @rip RO3[10] -attr @name R_rs1[10] -hierPin regfile_inst R_rs1[10] -pin regfile_inst|reg_file_s_reg RO3[10]
load net regfile_inst|R_rs1[11] -attr @rip RO3[11] -attr @name R_rs1[11] -hierPin regfile_inst R_rs1[11] -pin regfile_inst|reg_file_s_reg RO3[11]
load net regfile_inst|R_rs1[12] -attr @rip RO3[12] -attr @name R_rs1[12] -hierPin regfile_inst R_rs1[12] -pin regfile_inst|reg_file_s_reg RO3[12]
load net regfile_inst|R_rs1[13] -attr @rip RO3[13] -attr @name R_rs1[13] -hierPin regfile_inst R_rs1[13] -pin regfile_inst|reg_file_s_reg RO3[13]
load net regfile_inst|R_rs1[14] -attr @rip RO3[14] -attr @name R_rs1[14] -hierPin regfile_inst R_rs1[14] -pin regfile_inst|reg_file_s_reg RO3[14]
load net regfile_inst|R_rs1[15] -attr @rip RO3[15] -attr @name R_rs1[15] -hierPin regfile_inst R_rs1[15] -pin regfile_inst|reg_file_s_reg RO3[15]
load net regfile_inst|R_rs1[16] -attr @rip RO3[16] -attr @name R_rs1[16] -hierPin regfile_inst R_rs1[16] -pin regfile_inst|reg_file_s_reg RO3[16]
load net regfile_inst|R_rs1[17] -attr @rip RO3[17] -attr @name R_rs1[17] -hierPin regfile_inst R_rs1[17] -pin regfile_inst|reg_file_s_reg RO3[17]
load net regfile_inst|R_rs1[18] -attr @rip RO3[18] -attr @name R_rs1[18] -hierPin regfile_inst R_rs1[18] -pin regfile_inst|reg_file_s_reg RO3[18]
load net regfile_inst|R_rs1[19] -attr @rip RO3[19] -attr @name R_rs1[19] -hierPin regfile_inst R_rs1[19] -pin regfile_inst|reg_file_s_reg RO3[19]
load net regfile_inst|R_rs1[1] -attr @rip RO3[1] -attr @name R_rs1[1] -hierPin regfile_inst R_rs1[1] -pin regfile_inst|reg_file_s_reg RO3[1]
load net regfile_inst|R_rs1[20] -attr @rip RO3[20] -attr @name R_rs1[20] -hierPin regfile_inst R_rs1[20] -pin regfile_inst|reg_file_s_reg RO3[20]
load net regfile_inst|R_rs1[21] -attr @rip RO3[21] -attr @name R_rs1[21] -hierPin regfile_inst R_rs1[21] -pin regfile_inst|reg_file_s_reg RO3[21]
load net regfile_inst|R_rs1[22] -attr @rip RO3[22] -attr @name R_rs1[22] -hierPin regfile_inst R_rs1[22] -pin regfile_inst|reg_file_s_reg RO3[22]
load net regfile_inst|R_rs1[23] -attr @rip RO3[23] -attr @name R_rs1[23] -hierPin regfile_inst R_rs1[23] -pin regfile_inst|reg_file_s_reg RO3[23]
load net regfile_inst|R_rs1[24] -attr @rip RO3[24] -attr @name R_rs1[24] -hierPin regfile_inst R_rs1[24] -pin regfile_inst|reg_file_s_reg RO3[24]
load net regfile_inst|R_rs1[25] -attr @rip RO3[25] -attr @name R_rs1[25] -hierPin regfile_inst R_rs1[25] -pin regfile_inst|reg_file_s_reg RO3[25]
load net regfile_inst|R_rs1[26] -attr @rip RO3[26] -attr @name R_rs1[26] -hierPin regfile_inst R_rs1[26] -pin regfile_inst|reg_file_s_reg RO3[26]
load net regfile_inst|R_rs1[27] -attr @rip RO3[27] -attr @name R_rs1[27] -hierPin regfile_inst R_rs1[27] -pin regfile_inst|reg_file_s_reg RO3[27]
load net regfile_inst|R_rs1[28] -attr @rip RO3[28] -attr @name R_rs1[28] -hierPin regfile_inst R_rs1[28] -pin regfile_inst|reg_file_s_reg RO3[28]
load net regfile_inst|R_rs1[29] -attr @rip RO3[29] -attr @name R_rs1[29] -hierPin regfile_inst R_rs1[29] -pin regfile_inst|reg_file_s_reg RO3[29]
load net regfile_inst|R_rs1[2] -attr @rip RO3[2] -attr @name R_rs1[2] -hierPin regfile_inst R_rs1[2] -pin regfile_inst|reg_file_s_reg RO3[2]
load net regfile_inst|R_rs1[30] -attr @rip RO3[30] -attr @name R_rs1[30] -hierPin regfile_inst R_rs1[30] -pin regfile_inst|reg_file_s_reg RO3[30]
load net regfile_inst|R_rs1[31] -attr @rip RO3[31] -attr @name R_rs1[31] -hierPin regfile_inst R_rs1[31] -pin regfile_inst|reg_file_s_reg RO3[31]
load net regfile_inst|R_rs1[3] -attr @rip RO3[3] -attr @name R_rs1[3] -hierPin regfile_inst R_rs1[3] -pin regfile_inst|reg_file_s_reg RO3[3]
load net regfile_inst|R_rs1[4] -attr @rip RO3[4] -attr @name R_rs1[4] -hierPin regfile_inst R_rs1[4] -pin regfile_inst|reg_file_s_reg RO3[4]
load net regfile_inst|R_rs1[5] -attr @rip RO3[5] -attr @name R_rs1[5] -hierPin regfile_inst R_rs1[5] -pin regfile_inst|reg_file_s_reg RO3[5]
load net regfile_inst|R_rs1[6] -attr @rip RO3[6] -attr @name R_rs1[6] -hierPin regfile_inst R_rs1[6] -pin regfile_inst|reg_file_s_reg RO3[6]
load net regfile_inst|R_rs1[7] -attr @rip RO3[7] -attr @name R_rs1[7] -hierPin regfile_inst R_rs1[7] -pin regfile_inst|reg_file_s_reg RO3[7]
load net regfile_inst|R_rs1[8] -attr @rip RO3[8] -attr @name R_rs1[8] -hierPin regfile_inst R_rs1[8] -pin regfile_inst|reg_file_s_reg RO3[8]
load net regfile_inst|R_rs1[9] -attr @rip RO3[9] -attr @name R_rs1[9] -hierPin regfile_inst R_rs1[9] -pin regfile_inst|reg_file_s_reg RO3[9]
load net regfile_inst|R_rs2[0] -attr @rip RO2[0] -attr @name R_rs2[0] -hierPin regfile_inst R_rs2[0] -pin regfile_inst|reg_file_s_reg RO2[0]
load net regfile_inst|R_rs2[10] -attr @rip RO2[10] -attr @name R_rs2[10] -hierPin regfile_inst R_rs2[10] -pin regfile_inst|reg_file_s_reg RO2[10]
load net regfile_inst|R_rs2[11] -attr @rip RO2[11] -attr @name R_rs2[11] -hierPin regfile_inst R_rs2[11] -pin regfile_inst|reg_file_s_reg RO2[11]
load net regfile_inst|R_rs2[12] -attr @rip RO2[12] -attr @name R_rs2[12] -hierPin regfile_inst R_rs2[12] -pin regfile_inst|reg_file_s_reg RO2[12]
load net regfile_inst|R_rs2[13] -attr @rip RO2[13] -attr @name R_rs2[13] -hierPin regfile_inst R_rs2[13] -pin regfile_inst|reg_file_s_reg RO2[13]
load net regfile_inst|R_rs2[14] -attr @rip RO2[14] -attr @name R_rs2[14] -hierPin regfile_inst R_rs2[14] -pin regfile_inst|reg_file_s_reg RO2[14]
load net regfile_inst|R_rs2[15] -attr @rip RO2[15] -attr @name R_rs2[15] -hierPin regfile_inst R_rs2[15] -pin regfile_inst|reg_file_s_reg RO2[15]
load net regfile_inst|R_rs2[16] -attr @rip RO2[16] -attr @name R_rs2[16] -hierPin regfile_inst R_rs2[16] -pin regfile_inst|reg_file_s_reg RO2[16]
load net regfile_inst|R_rs2[17] -attr @rip RO2[17] -attr @name R_rs2[17] -hierPin regfile_inst R_rs2[17] -pin regfile_inst|reg_file_s_reg RO2[17]
load net regfile_inst|R_rs2[18] -attr @rip RO2[18] -attr @name R_rs2[18] -hierPin regfile_inst R_rs2[18] -pin regfile_inst|reg_file_s_reg RO2[18]
load net regfile_inst|R_rs2[19] -attr @rip RO2[19] -attr @name R_rs2[19] -hierPin regfile_inst R_rs2[19] -pin regfile_inst|reg_file_s_reg RO2[19]
load net regfile_inst|R_rs2[1] -attr @rip RO2[1] -attr @name R_rs2[1] -hierPin regfile_inst R_rs2[1] -pin regfile_inst|reg_file_s_reg RO2[1]
load net regfile_inst|R_rs2[20] -attr @rip RO2[20] -attr @name R_rs2[20] -hierPin regfile_inst R_rs2[20] -pin regfile_inst|reg_file_s_reg RO2[20]
load net regfile_inst|R_rs2[21] -attr @rip RO2[21] -attr @name R_rs2[21] -hierPin regfile_inst R_rs2[21] -pin regfile_inst|reg_file_s_reg RO2[21]
load net regfile_inst|R_rs2[22] -attr @rip RO2[22] -attr @name R_rs2[22] -hierPin regfile_inst R_rs2[22] -pin regfile_inst|reg_file_s_reg RO2[22]
load net regfile_inst|R_rs2[23] -attr @rip RO2[23] -attr @name R_rs2[23] -hierPin regfile_inst R_rs2[23] -pin regfile_inst|reg_file_s_reg RO2[23]
load net regfile_inst|R_rs2[24] -attr @rip RO2[24] -attr @name R_rs2[24] -hierPin regfile_inst R_rs2[24] -pin regfile_inst|reg_file_s_reg RO2[24]
load net regfile_inst|R_rs2[25] -attr @rip RO2[25] -attr @name R_rs2[25] -hierPin regfile_inst R_rs2[25] -pin regfile_inst|reg_file_s_reg RO2[25]
load net regfile_inst|R_rs2[26] -attr @rip RO2[26] -attr @name R_rs2[26] -hierPin regfile_inst R_rs2[26] -pin regfile_inst|reg_file_s_reg RO2[26]
load net regfile_inst|R_rs2[27] -attr @rip RO2[27] -attr @name R_rs2[27] -hierPin regfile_inst R_rs2[27] -pin regfile_inst|reg_file_s_reg RO2[27]
load net regfile_inst|R_rs2[28] -attr @rip RO2[28] -attr @name R_rs2[28] -hierPin regfile_inst R_rs2[28] -pin regfile_inst|reg_file_s_reg RO2[28]
load net regfile_inst|R_rs2[29] -attr @rip RO2[29] -attr @name R_rs2[29] -hierPin regfile_inst R_rs2[29] -pin regfile_inst|reg_file_s_reg RO2[29]
load net regfile_inst|R_rs2[2] -attr @rip RO2[2] -attr @name R_rs2[2] -hierPin regfile_inst R_rs2[2] -pin regfile_inst|reg_file_s_reg RO2[2]
load net regfile_inst|R_rs2[30] -attr @rip RO2[30] -attr @name R_rs2[30] -hierPin regfile_inst R_rs2[30] -pin regfile_inst|reg_file_s_reg RO2[30]
load net regfile_inst|R_rs2[31] -attr @rip RO2[31] -attr @name R_rs2[31] -hierPin regfile_inst R_rs2[31] -pin regfile_inst|reg_file_s_reg RO2[31]
load net regfile_inst|R_rs2[3] -attr @rip RO2[3] -attr @name R_rs2[3] -hierPin regfile_inst R_rs2[3] -pin regfile_inst|reg_file_s_reg RO2[3]
load net regfile_inst|R_rs2[4] -attr @rip RO2[4] -attr @name R_rs2[4] -hierPin regfile_inst R_rs2[4] -pin regfile_inst|reg_file_s_reg RO2[4]
load net regfile_inst|R_rs2[5] -attr @rip RO2[5] -attr @name R_rs2[5] -hierPin regfile_inst R_rs2[5] -pin regfile_inst|reg_file_s_reg RO2[5]
load net regfile_inst|R_rs2[6] -attr @rip RO2[6] -attr @name R_rs2[6] -hierPin regfile_inst R_rs2[6] -pin regfile_inst|reg_file_s_reg RO2[6]
load net regfile_inst|R_rs2[7] -attr @rip RO2[7] -attr @name R_rs2[7] -hierPin regfile_inst R_rs2[7] -pin regfile_inst|reg_file_s_reg RO2[7]
load net regfile_inst|R_rs2[8] -attr @rip RO2[8] -attr @name R_rs2[8] -hierPin regfile_inst R_rs2[8] -pin regfile_inst|reg_file_s_reg RO2[8]
load net regfile_inst|R_rs2[9] -attr @rip RO2[9] -attr @name R_rs2[9] -hierPin regfile_inst R_rs2[9] -pin regfile_inst|reg_file_s_reg RO2[9]
load net regfile_inst|clk -attr @name clk -hierPin regfile_inst clk -pin regfile_inst|reg_file_s_reg WCLK
netloc regfile_inst|clk 1 0 3 NJ 58 NJ 58 1900
load net regfile_inst|p_0_out -attr @name p_0_out -pin regfile_inst|RTL_AND O -pin regfile_inst|reg_file_s_reg WE1
netloc regfile_inst|p_0_out 1 2 1 1880 128n
load net regfile_inst|rd[0] -attr @rip rd[0] -attr @name rd[0] -hierPin regfile_inst rd[0] -pin regfile_inst|RTL_NEQ I0[0] -pin regfile_inst|reg_file_s_reg WA1[0]
load net regfile_inst|rd[1] -attr @rip rd[1] -attr @name rd[1] -hierPin regfile_inst rd[1] -pin regfile_inst|RTL_NEQ I0[1] -pin regfile_inst|reg_file_s_reg WA1[1]
load net regfile_inst|rd[2] -attr @rip rd[2] -attr @name rd[2] -hierPin regfile_inst rd[2] -pin regfile_inst|RTL_NEQ I0[2] -pin regfile_inst|reg_file_s_reg WA1[2]
load net regfile_inst|rd[3] -attr @rip rd[3] -attr @name rd[3] -hierPin regfile_inst rd[3] -pin regfile_inst|RTL_NEQ I0[3] -pin regfile_inst|reg_file_s_reg WA1[3]
load net regfile_inst|rd[4] -attr @rip rd[4] -attr @name rd[4] -hierPin regfile_inst rd[4] -pin regfile_inst|RTL_NEQ I0[4] -pin regfile_inst|reg_file_s_reg WA1[4]
load net regfile_inst|rs1[0] -attr @rip rs1[0] -attr @name rs1[0] -hierPin regfile_inst rs1[0] -pin regfile_inst|reg_file_s_reg RA3[0]
load net regfile_inst|rs1[1] -attr @rip rs1[1] -attr @name rs1[1] -hierPin regfile_inst rs1[1] -pin regfile_inst|reg_file_s_reg RA3[1]
load net regfile_inst|rs1[2] -attr @rip rs1[2] -attr @name rs1[2] -hierPin regfile_inst rs1[2] -pin regfile_inst|reg_file_s_reg RA3[2]
load net regfile_inst|rs1[3] -attr @rip rs1[3] -attr @name rs1[3] -hierPin regfile_inst rs1[3] -pin regfile_inst|reg_file_s_reg RA3[3]
load net regfile_inst|rs1[4] -attr @rip rs1[4] -attr @name rs1[4] -hierPin regfile_inst rs1[4] -pin regfile_inst|reg_file_s_reg RA3[4]
load net regfile_inst|rs2[0] -attr @rip rs2[0] -attr @name rs2[0] -hierPin regfile_inst rs2[0] -pin regfile_inst|reg_file_s_reg RA2[0]
load net regfile_inst|rs2[1] -attr @rip rs2[1] -attr @name rs2[1] -hierPin regfile_inst rs2[1] -pin regfile_inst|reg_file_s_reg RA2[1]
load net regfile_inst|rs2[2] -attr @rip rs2[2] -attr @name rs2[2] -hierPin regfile_inst rs2[2] -pin regfile_inst|reg_file_s_reg RA2[2]
load net regfile_inst|rs2[3] -attr @rip rs2[3] -attr @name rs2[3] -hierPin regfile_inst rs2[3] -pin regfile_inst|reg_file_s_reg RA2[3]
load net regfile_inst|rs2[4] -attr @rip rs2[4] -attr @name rs2[4] -hierPin regfile_inst rs2[4] -pin regfile_inst|reg_file_s_reg RA2[4]
load net regfile_inst|wr_data[0] -attr @rip wr_data[0] -attr @name wr_data[0] -hierPin regfile_inst wr_data[0] -pin regfile_inst|reg_file_s_reg WD1[0]
load net regfile_inst|wr_data[10] -attr @rip wr_data[10] -attr @name wr_data[10] -hierPin regfile_inst wr_data[10] -pin regfile_inst|reg_file_s_reg WD1[10]
load net regfile_inst|wr_data[11] -attr @rip wr_data[11] -attr @name wr_data[11] -hierPin regfile_inst wr_data[11] -pin regfile_inst|reg_file_s_reg WD1[11]
load net regfile_inst|wr_data[12] -attr @rip wr_data[12] -attr @name wr_data[12] -hierPin regfile_inst wr_data[12] -pin regfile_inst|reg_file_s_reg WD1[12]
load net regfile_inst|wr_data[13] -attr @rip wr_data[13] -attr @name wr_data[13] -hierPin regfile_inst wr_data[13] -pin regfile_inst|reg_file_s_reg WD1[13]
load net regfile_inst|wr_data[14] -attr @rip wr_data[14] -attr @name wr_data[14] -hierPin regfile_inst wr_data[14] -pin regfile_inst|reg_file_s_reg WD1[14]
load net regfile_inst|wr_data[15] -attr @rip wr_data[15] -attr @name wr_data[15] -hierPin regfile_inst wr_data[15] -pin regfile_inst|reg_file_s_reg WD1[15]
load net regfile_inst|wr_data[16] -attr @rip wr_data[16] -attr @name wr_data[16] -hierPin regfile_inst wr_data[16] -pin regfile_inst|reg_file_s_reg WD1[16]
load net regfile_inst|wr_data[17] -attr @rip wr_data[17] -attr @name wr_data[17] -hierPin regfile_inst wr_data[17] -pin regfile_inst|reg_file_s_reg WD1[17]
load net regfile_inst|wr_data[18] -attr @rip wr_data[18] -attr @name wr_data[18] -hierPin regfile_inst wr_data[18] -pin regfile_inst|reg_file_s_reg WD1[18]
load net regfile_inst|wr_data[19] -attr @rip wr_data[19] -attr @name wr_data[19] -hierPin regfile_inst wr_data[19] -pin regfile_inst|reg_file_s_reg WD1[19]
load net regfile_inst|wr_data[1] -attr @rip wr_data[1] -attr @name wr_data[1] -hierPin regfile_inst wr_data[1] -pin regfile_inst|reg_file_s_reg WD1[1]
load net regfile_inst|wr_data[20] -attr @rip wr_data[20] -attr @name wr_data[20] -hierPin regfile_inst wr_data[20] -pin regfile_inst|reg_file_s_reg WD1[20]
load net regfile_inst|wr_data[21] -attr @rip wr_data[21] -attr @name wr_data[21] -hierPin regfile_inst wr_data[21] -pin regfile_inst|reg_file_s_reg WD1[21]
load net regfile_inst|wr_data[22] -attr @rip wr_data[22] -attr @name wr_data[22] -hierPin regfile_inst wr_data[22] -pin regfile_inst|reg_file_s_reg WD1[22]
load net regfile_inst|wr_data[23] -attr @rip wr_data[23] -attr @name wr_data[23] -hierPin regfile_inst wr_data[23] -pin regfile_inst|reg_file_s_reg WD1[23]
load net regfile_inst|wr_data[24] -attr @rip wr_data[24] -attr @name wr_data[24] -hierPin regfile_inst wr_data[24] -pin regfile_inst|reg_file_s_reg WD1[24]
load net regfile_inst|wr_data[25] -attr @rip wr_data[25] -attr @name wr_data[25] -hierPin regfile_inst wr_data[25] -pin regfile_inst|reg_file_s_reg WD1[25]
load net regfile_inst|wr_data[26] -attr @rip wr_data[26] -attr @name wr_data[26] -hierPin regfile_inst wr_data[26] -pin regfile_inst|reg_file_s_reg WD1[26]
load net regfile_inst|wr_data[27] -attr @rip wr_data[27] -attr @name wr_data[27] -hierPin regfile_inst wr_data[27] -pin regfile_inst|reg_file_s_reg WD1[27]
load net regfile_inst|wr_data[28] -attr @rip wr_data[28] -attr @name wr_data[28] -hierPin regfile_inst wr_data[28] -pin regfile_inst|reg_file_s_reg WD1[28]
load net regfile_inst|wr_data[29] -attr @rip wr_data[29] -attr @name wr_data[29] -hierPin regfile_inst wr_data[29] -pin regfile_inst|reg_file_s_reg WD1[29]
load net regfile_inst|wr_data[2] -attr @rip wr_data[2] -attr @name wr_data[2] -hierPin regfile_inst wr_data[2] -pin regfile_inst|reg_file_s_reg WD1[2]
load net regfile_inst|wr_data[30] -attr @rip wr_data[30] -attr @name wr_data[30] -hierPin regfile_inst wr_data[30] -pin regfile_inst|reg_file_s_reg WD1[30]
load net regfile_inst|wr_data[31] -attr @rip wr_data[31] -attr @name wr_data[31] -hierPin regfile_inst wr_data[31] -pin regfile_inst|reg_file_s_reg WD1[31]
load net regfile_inst|wr_data[3] -attr @rip wr_data[3] -attr @name wr_data[3] -hierPin regfile_inst wr_data[3] -pin regfile_inst|reg_file_s_reg WD1[3]
load net regfile_inst|wr_data[4] -attr @rip wr_data[4] -attr @name wr_data[4] -hierPin regfile_inst wr_data[4] -pin regfile_inst|reg_file_s_reg WD1[4]
load net regfile_inst|wr_data[5] -attr @rip wr_data[5] -attr @name wr_data[5] -hierPin regfile_inst wr_data[5] -pin regfile_inst|reg_file_s_reg WD1[5]
load net regfile_inst|wr_data[6] -attr @rip wr_data[6] -attr @name wr_data[6] -hierPin regfile_inst wr_data[6] -pin regfile_inst|reg_file_s_reg WD1[6]
load net regfile_inst|wr_data[7] -attr @rip wr_data[7] -attr @name wr_data[7] -hierPin regfile_inst wr_data[7] -pin regfile_inst|reg_file_s_reg WD1[7]
load net regfile_inst|wr_data[8] -attr @rip wr_data[8] -attr @name wr_data[8] -hierPin regfile_inst wr_data[8] -pin regfile_inst|reg_file_s_reg WD1[8]
load net regfile_inst|wr_data[9] -attr @rip wr_data[9] -attr @name wr_data[9] -hierPin regfile_inst wr_data[9] -pin regfile_inst|reg_file_s_reg WD1[9]
load net regfile_inst|wr_en -attr @name wr_en -hierPin regfile_inst wr_en -pin regfile_inst|RTL_AND I1
netloc regfile_inst|wr_en 1 0 2 NJ 258 1730
load net immgen_inst|<const0> -ground -attr @rip 0 -attr @name <const0> -pin immgen_inst|imm_gen_i I2[0] -pin immgen_inst|imm_gen_i I3[0]
load net immgen_inst|imm_gen[0] -attr @rip O[0] -attr @name imm_gen[0] -hierPin immgen_inst imm_gen[0] -pin immgen_inst|imm_gen_i O[0]
load net immgen_inst|imm_gen[10] -attr @rip O[10] -attr @name imm_gen[10] -hierPin immgen_inst imm_gen[10] -pin immgen_inst|imm_gen_i O[10]
load net immgen_inst|imm_gen[11] -attr @rip O[11] -attr @name imm_gen[11] -hierPin immgen_inst imm_gen[11] -pin immgen_inst|imm_gen_i O[11]
load net immgen_inst|imm_gen[12] -attr @rip O[12] -attr @name imm_gen[12] -hierPin immgen_inst imm_gen[12] -pin immgen_inst|imm_gen_i O[12]
load net immgen_inst|imm_gen[13] -attr @rip O[13] -attr @name imm_gen[13] -hierPin immgen_inst imm_gen[13] -pin immgen_inst|imm_gen_i O[13]
load net immgen_inst|imm_gen[14] -attr @rip O[14] -attr @name imm_gen[14] -hierPin immgen_inst imm_gen[14] -pin immgen_inst|imm_gen_i O[14]
load net immgen_inst|imm_gen[15] -attr @rip O[15] -attr @name imm_gen[15] -hierPin immgen_inst imm_gen[15] -pin immgen_inst|imm_gen_i O[15]
load net immgen_inst|imm_gen[16] -attr @rip O[16] -attr @name imm_gen[16] -hierPin immgen_inst imm_gen[16] -pin immgen_inst|imm_gen_i O[16]
load net immgen_inst|imm_gen[17] -attr @rip O[17] -attr @name imm_gen[17] -hierPin immgen_inst imm_gen[17] -pin immgen_inst|imm_gen_i O[17]
load net immgen_inst|imm_gen[18] -attr @rip O[18] -attr @name imm_gen[18] -hierPin immgen_inst imm_gen[18] -pin immgen_inst|imm_gen_i O[18]
load net immgen_inst|imm_gen[19] -attr @rip O[19] -attr @name imm_gen[19] -hierPin immgen_inst imm_gen[19] -pin immgen_inst|imm_gen_i O[19]
load net immgen_inst|imm_gen[1] -attr @rip O[1] -attr @name imm_gen[1] -hierPin immgen_inst imm_gen[1] -pin immgen_inst|imm_gen_i O[1]
load net immgen_inst|imm_gen[20] -attr @rip O[20] -attr @name imm_gen[20] -hierPin immgen_inst imm_gen[20] -pin immgen_inst|imm_gen_i O[20]
load net immgen_inst|imm_gen[21] -attr @rip O[21] -attr @name imm_gen[21] -hierPin immgen_inst imm_gen[21] -pin immgen_inst|imm_gen_i O[21]
load net immgen_inst|imm_gen[22] -attr @rip O[22] -attr @name imm_gen[22] -hierPin immgen_inst imm_gen[22] -pin immgen_inst|imm_gen_i O[22]
load net immgen_inst|imm_gen[23] -attr @rip O[23] -attr @name imm_gen[23] -hierPin immgen_inst imm_gen[23] -pin immgen_inst|imm_gen_i O[23]
load net immgen_inst|imm_gen[24] -attr @rip O[24] -attr @name imm_gen[24] -hierPin immgen_inst imm_gen[24] -pin immgen_inst|imm_gen_i O[24]
load net immgen_inst|imm_gen[25] -attr @rip O[25] -attr @name imm_gen[25] -hierPin immgen_inst imm_gen[25] -pin immgen_inst|imm_gen_i O[25]
load net immgen_inst|imm_gen[26] -attr @rip O[26] -attr @name imm_gen[26] -hierPin immgen_inst imm_gen[26] -pin immgen_inst|imm_gen_i O[26]
load net immgen_inst|imm_gen[27] -attr @rip O[27] -attr @name imm_gen[27] -hierPin immgen_inst imm_gen[27] -pin immgen_inst|imm_gen_i O[27]
load net immgen_inst|imm_gen[28] -attr @rip O[28] -attr @name imm_gen[28] -hierPin immgen_inst imm_gen[28] -pin immgen_inst|imm_gen_i O[28]
load net immgen_inst|imm_gen[29] -attr @rip O[29] -attr @name imm_gen[29] -hierPin immgen_inst imm_gen[29] -pin immgen_inst|imm_gen_i O[29]
load net immgen_inst|imm_gen[2] -attr @rip O[2] -attr @name imm_gen[2] -hierPin immgen_inst imm_gen[2] -pin immgen_inst|imm_gen_i O[2]
load net immgen_inst|imm_gen[30] -attr @rip O[30] -attr @name imm_gen[30] -hierPin immgen_inst imm_gen[30] -pin immgen_inst|imm_gen_i O[30]
load net immgen_inst|imm_gen[31] -attr @rip O[31] -attr @name imm_gen[31] -hierPin immgen_inst imm_gen[31] -pin immgen_inst|imm_gen_i O[31]
load net immgen_inst|imm_gen[3] -attr @rip O[3] -attr @name imm_gen[3] -hierPin immgen_inst imm_gen[3] -pin immgen_inst|imm_gen_i O[3]
load net immgen_inst|imm_gen[4] -attr @rip O[4] -attr @name imm_gen[4] -hierPin immgen_inst imm_gen[4] -pin immgen_inst|imm_gen_i O[4]
load net immgen_inst|imm_gen[5] -attr @rip O[5] -attr @name imm_gen[5] -hierPin immgen_inst imm_gen[5] -pin immgen_inst|imm_gen_i O[5]
load net immgen_inst|imm_gen[6] -attr @rip O[6] -attr @name imm_gen[6] -hierPin immgen_inst imm_gen[6] -pin immgen_inst|imm_gen_i O[6]
load net immgen_inst|imm_gen[7] -attr @rip O[7] -attr @name imm_gen[7] -hierPin immgen_inst imm_gen[7] -pin immgen_inst|imm_gen_i O[7]
load net immgen_inst|imm_gen[8] -attr @rip O[8] -attr @name imm_gen[8] -hierPin immgen_inst imm_gen[8] -pin immgen_inst|imm_gen_i O[8]
load net immgen_inst|imm_gen[9] -attr @rip O[9] -attr @name imm_gen[9] -hierPin immgen_inst imm_gen[9] -pin immgen_inst|imm_gen_i O[9]
load net immgen_inst|ins[10] -attr @rip ins[10] -attr @name ins[10] -hierPin immgen_inst ins[10] -pin immgen_inst|imm_gen_i I1[3] -pin immgen_inst|imm_gen_i I2[3]
load net immgen_inst|ins[11] -attr @rip ins[11] -attr @name ins[11] -hierPin immgen_inst ins[11] -pin immgen_inst|imm_gen_i I1[4] -pin immgen_inst|imm_gen_i I2[4]
load net immgen_inst|ins[12] -attr @rip ins[12] -attr @name ins[12] -hierPin immgen_inst ins[12] -pin immgen_inst|imm_gen_i I3[12]
load net immgen_inst|ins[13] -attr @rip ins[13] -attr @name ins[13] -hierPin immgen_inst ins[13] -pin immgen_inst|imm_gen_i I3[13]
load net immgen_inst|ins[14] -attr @rip ins[14] -attr @name ins[14] -hierPin immgen_inst ins[14] -pin immgen_inst|imm_gen_i I3[14]
load net immgen_inst|ins[15] -attr @rip ins[15] -attr @name ins[15] -hierPin immgen_inst ins[15] -pin immgen_inst|imm_gen_i I3[15]
load net immgen_inst|ins[16] -attr @rip ins[16] -attr @name ins[16] -hierPin immgen_inst ins[16] -pin immgen_inst|imm_gen_i I3[16]
load net immgen_inst|ins[17] -attr @rip ins[17] -attr @name ins[17] -hierPin immgen_inst ins[17] -pin immgen_inst|imm_gen_i I3[17]
load net immgen_inst|ins[18] -attr @rip ins[18] -attr @name ins[18] -hierPin immgen_inst ins[18] -pin immgen_inst|imm_gen_i I3[18]
load net immgen_inst|ins[19] -attr @rip ins[19] -attr @name ins[19] -hierPin immgen_inst ins[19] -pin immgen_inst|imm_gen_i I3[19]
load net immgen_inst|ins[20] -attr @rip ins[20] -attr @name ins[20] -hierPin immgen_inst ins[20] -pin immgen_inst|imm_gen_i I0[0] -pin immgen_inst|imm_gen_i I3[11]
load net immgen_inst|ins[21] -attr @rip ins[21] -attr @name ins[21] -hierPin immgen_inst ins[21] -pin immgen_inst|imm_gen_i I0[1] -pin immgen_inst|imm_gen_i I3[1]
load net immgen_inst|ins[22] -attr @rip ins[22] -attr @name ins[22] -hierPin immgen_inst ins[22] -pin immgen_inst|imm_gen_i I0[2] -pin immgen_inst|imm_gen_i I3[2]
load net immgen_inst|ins[23] -attr @rip ins[23] -attr @name ins[23] -hierPin immgen_inst ins[23] -pin immgen_inst|imm_gen_i I0[3] -pin immgen_inst|imm_gen_i I3[3]
load net immgen_inst|ins[24] -attr @rip ins[24] -attr @name ins[24] -hierPin immgen_inst ins[24] -pin immgen_inst|imm_gen_i I0[4] -pin immgen_inst|imm_gen_i I3[4]
load net immgen_inst|ins[25] -attr @rip ins[25] -attr @name ins[25] -hierPin immgen_inst ins[25] -pin immgen_inst|imm_gen_i I0[5] -pin immgen_inst|imm_gen_i I1[5] -pin immgen_inst|imm_gen_i I2[5] -pin immgen_inst|imm_gen_i I3[5]
load net immgen_inst|ins[26] -attr @rip ins[26] -attr @name ins[26] -hierPin immgen_inst ins[26] -pin immgen_inst|imm_gen_i I0[6] -pin immgen_inst|imm_gen_i I1[6] -pin immgen_inst|imm_gen_i I2[6] -pin immgen_inst|imm_gen_i I3[6]
load net immgen_inst|ins[27] -attr @rip ins[27] -attr @name ins[27] -hierPin immgen_inst ins[27] -pin immgen_inst|imm_gen_i I0[7] -pin immgen_inst|imm_gen_i I1[7] -pin immgen_inst|imm_gen_i I2[7] -pin immgen_inst|imm_gen_i I3[7]
load net immgen_inst|ins[28] -attr @rip ins[28] -attr @name ins[28] -hierPin immgen_inst ins[28] -pin immgen_inst|imm_gen_i I0[8] -pin immgen_inst|imm_gen_i I1[8] -pin immgen_inst|imm_gen_i I2[8] -pin immgen_inst|imm_gen_i I3[8]
load net immgen_inst|ins[29] -attr @rip ins[29] -attr @name ins[29] -hierPin immgen_inst ins[29] -pin immgen_inst|imm_gen_i I0[9] -pin immgen_inst|imm_gen_i I1[9] -pin immgen_inst|imm_gen_i I2[9] -pin immgen_inst|imm_gen_i I3[9]
load net immgen_inst|ins[30] -attr @rip ins[30] -attr @name ins[30] -hierPin immgen_inst ins[30] -pin immgen_inst|imm_gen_i I0[10] -pin immgen_inst|imm_gen_i I1[10] -pin immgen_inst|imm_gen_i I2[10] -pin immgen_inst|imm_gen_i I3[10]
load net immgen_inst|ins[31] -attr @rip ins[31] -attr @name ins[31] -hierPin immgen_inst ins[31] -pin immgen_inst|imm_gen_i I0[31] -pin immgen_inst|imm_gen_i I0[30] -pin immgen_inst|imm_gen_i I0[29] -pin immgen_inst|imm_gen_i I0[28] -pin immgen_inst|imm_gen_i I0[27] -pin immgen_inst|imm_gen_i I0[26] -pin immgen_inst|imm_gen_i I0[25] -pin immgen_inst|imm_gen_i I0[24] -pin immgen_inst|imm_gen_i I0[23] -pin immgen_inst|imm_gen_i I0[22] -pin immgen_inst|imm_gen_i I0[21] -pin immgen_inst|imm_gen_i I0[20] -pin immgen_inst|imm_gen_i I0[19] -pin immgen_inst|imm_gen_i I0[18] -pin immgen_inst|imm_gen_i I0[17] -pin immgen_inst|imm_gen_i I0[16] -pin immgen_inst|imm_gen_i I0[15] -pin immgen_inst|imm_gen_i I0[14] -pin immgen_inst|imm_gen_i I0[13] -pin immgen_inst|imm_gen_i I0[12] -pin immgen_inst|imm_gen_i I0[11] -pin immgen_inst|imm_gen_i I1[31] -pin immgen_inst|imm_gen_i I1[30] -pin immgen_inst|imm_gen_i I1[29] -pin immgen_inst|imm_gen_i I1[28] -pin immgen_inst|imm_gen_i I1[27] -pin immgen_inst|imm_gen_i I1[26] -pin immgen_inst|imm_gen_i I1[25] -pin immgen_inst|imm_gen_i I1[24] -pin immgen_inst|imm_gen_i I1[23] -pin immgen_inst|imm_gen_i I1[22] -pin immgen_inst|imm_gen_i I1[21] -pin immgen_inst|imm_gen_i I1[20] -pin immgen_inst|imm_gen_i I1[19] -pin immgen_inst|imm_gen_i I1[18] -pin immgen_inst|imm_gen_i I1[17] -pin immgen_inst|imm_gen_i I1[16] -pin immgen_inst|imm_gen_i I1[15] -pin immgen_inst|imm_gen_i I1[14] -pin immgen_inst|imm_gen_i I1[13] -pin immgen_inst|imm_gen_i I1[12] -pin immgen_inst|imm_gen_i I1[11] -pin immgen_inst|imm_gen_i I2[31] -pin immgen_inst|imm_gen_i I2[30] -pin immgen_inst|imm_gen_i I2[29] -pin immgen_inst|imm_gen_i I2[28] -pin immgen_inst|imm_gen_i I2[27] -pin immgen_inst|imm_gen_i I2[26] -pin immgen_inst|imm_gen_i I2[25] -pin immgen_inst|imm_gen_i I2[24] -pin immgen_inst|imm_gen_i I2[23] -pin immgen_inst|imm_gen_i I2[22] -pin immgen_inst|imm_gen_i I2[21] -pin immgen_inst|imm_gen_i I2[20] -pin immgen_inst|imm_gen_i I2[19] -pin immgen_inst|imm_gen_i I2[18] -pin immgen_inst|imm_gen_i I2[17] -pin immgen_inst|imm_gen_i I2[16] -pin immgen_inst|imm_gen_i I2[15] -pin immgen_inst|imm_gen_i I2[14] -pin immgen_inst|imm_gen_i I2[13] -pin immgen_inst|imm_gen_i I2[12] -pin immgen_inst|imm_gen_i I3[31] -pin immgen_inst|imm_gen_i I3[30] -pin immgen_inst|imm_gen_i I3[29] -pin immgen_inst|imm_gen_i I3[28] -pin immgen_inst|imm_gen_i I3[27] -pin immgen_inst|imm_gen_i I3[26] -pin immgen_inst|imm_gen_i I3[25] -pin immgen_inst|imm_gen_i I3[24] -pin immgen_inst|imm_gen_i I3[23] -pin immgen_inst|imm_gen_i I3[22] -pin immgen_inst|imm_gen_i I3[21] -pin immgen_inst|imm_gen_i I3[20]
load net immgen_inst|ins[7] -attr @rip ins[7] -attr @name ins[7] -hierPin immgen_inst ins[7] -pin immgen_inst|imm_gen_i I1[0] -pin immgen_inst|imm_gen_i I2[11]
load net immgen_inst|ins[8] -attr @rip ins[8] -attr @name ins[8] -hierPin immgen_inst ins[8] -pin immgen_inst|imm_gen_i I1[1] -pin immgen_inst|imm_gen_i I2[1]
load net immgen_inst|ins[9] -attr @rip ins[9] -attr @name ins[9] -hierPin immgen_inst ins[9] -pin immgen_inst|imm_gen_i I1[2] -pin immgen_inst|imm_gen_i I2[2]
load net immgen_inst|ins_sel[0] -attr @rip ins_sel[0] -attr @name ins_sel[0] -hierPin immgen_inst ins_sel[0] -pin immgen_inst|imm_gen_i S[0]
load net immgen_inst|ins_sel[1] -attr @rip ins_sel[1] -attr @name ins_sel[1] -hierPin immgen_inst ins_sel[1] -pin immgen_inst|imm_gen_i S[1]
load net alu_inst|R_rs1[0] -attr @rip R_rs1[0] -attr @name R_rs1[0] -hierPin alu_inst R_rs1[0] -pin alu_inst|alu_out_s0_i I0[0] -pin alu_inst|alu_out_s0_i__0 I0[0] -pin alu_inst|alu_out_s0_i__1 I0[0] -pin alu_inst|alu_out_s0_i__2 I0[0]
load net alu_inst|R_rs1[10] -attr @rip R_rs1[10] -attr @name R_rs1[10] -hierPin alu_inst R_rs1[10] -pin alu_inst|alu_out_s0_i I0[10] -pin alu_inst|alu_out_s0_i__0 I0[10] -pin alu_inst|alu_out_s0_i__1 I0[10] -pin alu_inst|alu_out_s0_i__2 I0[10]
load net alu_inst|R_rs1[11] -attr @rip R_rs1[11] -attr @name R_rs1[11] -hierPin alu_inst R_rs1[11] -pin alu_inst|alu_out_s0_i I0[11] -pin alu_inst|alu_out_s0_i__0 I0[11] -pin alu_inst|alu_out_s0_i__1 I0[11] -pin alu_inst|alu_out_s0_i__2 I0[11]
load net alu_inst|R_rs1[12] -attr @rip R_rs1[12] -attr @name R_rs1[12] -hierPin alu_inst R_rs1[12] -pin alu_inst|alu_out_s0_i I0[12] -pin alu_inst|alu_out_s0_i__0 I0[12] -pin alu_inst|alu_out_s0_i__1 I0[12] -pin alu_inst|alu_out_s0_i__2 I0[12]
load net alu_inst|R_rs1[13] -attr @rip R_rs1[13] -attr @name R_rs1[13] -hierPin alu_inst R_rs1[13] -pin alu_inst|alu_out_s0_i I0[13] -pin alu_inst|alu_out_s0_i__0 I0[13] -pin alu_inst|alu_out_s0_i__1 I0[13] -pin alu_inst|alu_out_s0_i__2 I0[13]
load net alu_inst|R_rs1[14] -attr @rip R_rs1[14] -attr @name R_rs1[14] -hierPin alu_inst R_rs1[14] -pin alu_inst|alu_out_s0_i I0[14] -pin alu_inst|alu_out_s0_i__0 I0[14] -pin alu_inst|alu_out_s0_i__1 I0[14] -pin alu_inst|alu_out_s0_i__2 I0[14]
load net alu_inst|R_rs1[15] -attr @rip R_rs1[15] -attr @name R_rs1[15] -hierPin alu_inst R_rs1[15] -pin alu_inst|alu_out_s0_i I0[15] -pin alu_inst|alu_out_s0_i__0 I0[15] -pin alu_inst|alu_out_s0_i__1 I0[15] -pin alu_inst|alu_out_s0_i__2 I0[15]
load net alu_inst|R_rs1[16] -attr @rip R_rs1[16] -attr @name R_rs1[16] -hierPin alu_inst R_rs1[16] -pin alu_inst|alu_out_s0_i I0[16] -pin alu_inst|alu_out_s0_i__0 I0[16] -pin alu_inst|alu_out_s0_i__1 I0[16] -pin alu_inst|alu_out_s0_i__2 I0[16]
load net alu_inst|R_rs1[17] -attr @rip R_rs1[17] -attr @name R_rs1[17] -hierPin alu_inst R_rs1[17] -pin alu_inst|alu_out_s0_i I0[17] -pin alu_inst|alu_out_s0_i__0 I0[17] -pin alu_inst|alu_out_s0_i__1 I0[17] -pin alu_inst|alu_out_s0_i__2 I0[17]
load net alu_inst|R_rs1[18] -attr @rip R_rs1[18] -attr @name R_rs1[18] -hierPin alu_inst R_rs1[18] -pin alu_inst|alu_out_s0_i I0[18] -pin alu_inst|alu_out_s0_i__0 I0[18] -pin alu_inst|alu_out_s0_i__1 I0[18] -pin alu_inst|alu_out_s0_i__2 I0[18]
load net alu_inst|R_rs1[19] -attr @rip R_rs1[19] -attr @name R_rs1[19] -hierPin alu_inst R_rs1[19] -pin alu_inst|alu_out_s0_i I0[19] -pin alu_inst|alu_out_s0_i__0 I0[19] -pin alu_inst|alu_out_s0_i__1 I0[19] -pin alu_inst|alu_out_s0_i__2 I0[19]
load net alu_inst|R_rs1[1] -attr @rip R_rs1[1] -attr @name R_rs1[1] -hierPin alu_inst R_rs1[1] -pin alu_inst|alu_out_s0_i I0[1] -pin alu_inst|alu_out_s0_i__0 I0[1] -pin alu_inst|alu_out_s0_i__1 I0[1] -pin alu_inst|alu_out_s0_i__2 I0[1]
load net alu_inst|R_rs1[20] -attr @rip R_rs1[20] -attr @name R_rs1[20] -hierPin alu_inst R_rs1[20] -pin alu_inst|alu_out_s0_i I0[20] -pin alu_inst|alu_out_s0_i__0 I0[20] -pin alu_inst|alu_out_s0_i__1 I0[20] -pin alu_inst|alu_out_s0_i__2 I0[20]
load net alu_inst|R_rs1[21] -attr @rip R_rs1[21] -attr @name R_rs1[21] -hierPin alu_inst R_rs1[21] -pin alu_inst|alu_out_s0_i I0[21] -pin alu_inst|alu_out_s0_i__0 I0[21] -pin alu_inst|alu_out_s0_i__1 I0[21] -pin alu_inst|alu_out_s0_i__2 I0[21]
load net alu_inst|R_rs1[22] -attr @rip R_rs1[22] -attr @name R_rs1[22] -hierPin alu_inst R_rs1[22] -pin alu_inst|alu_out_s0_i I0[22] -pin alu_inst|alu_out_s0_i__0 I0[22] -pin alu_inst|alu_out_s0_i__1 I0[22] -pin alu_inst|alu_out_s0_i__2 I0[22]
load net alu_inst|R_rs1[23] -attr @rip R_rs1[23] -attr @name R_rs1[23] -hierPin alu_inst R_rs1[23] -pin alu_inst|alu_out_s0_i I0[23] -pin alu_inst|alu_out_s0_i__0 I0[23] -pin alu_inst|alu_out_s0_i__1 I0[23] -pin alu_inst|alu_out_s0_i__2 I0[23]
load net alu_inst|R_rs1[24] -attr @rip R_rs1[24] -attr @name R_rs1[24] -hierPin alu_inst R_rs1[24] -pin alu_inst|alu_out_s0_i I0[24] -pin alu_inst|alu_out_s0_i__0 I0[24] -pin alu_inst|alu_out_s0_i__1 I0[24] -pin alu_inst|alu_out_s0_i__2 I0[24]
load net alu_inst|R_rs1[25] -attr @rip R_rs1[25] -attr @name R_rs1[25] -hierPin alu_inst R_rs1[25] -pin alu_inst|alu_out_s0_i I0[25] -pin alu_inst|alu_out_s0_i__0 I0[25] -pin alu_inst|alu_out_s0_i__1 I0[25] -pin alu_inst|alu_out_s0_i__2 I0[25]
load net alu_inst|R_rs1[26] -attr @rip R_rs1[26] -attr @name R_rs1[26] -hierPin alu_inst R_rs1[26] -pin alu_inst|alu_out_s0_i I0[26] -pin alu_inst|alu_out_s0_i__0 I0[26] -pin alu_inst|alu_out_s0_i__1 I0[26] -pin alu_inst|alu_out_s0_i__2 I0[26]
load net alu_inst|R_rs1[27] -attr @rip R_rs1[27] -attr @name R_rs1[27] -hierPin alu_inst R_rs1[27] -pin alu_inst|alu_out_s0_i I0[27] -pin alu_inst|alu_out_s0_i__0 I0[27] -pin alu_inst|alu_out_s0_i__1 I0[27] -pin alu_inst|alu_out_s0_i__2 I0[27]
load net alu_inst|R_rs1[28] -attr @rip R_rs1[28] -attr @name R_rs1[28] -hierPin alu_inst R_rs1[28] -pin alu_inst|alu_out_s0_i I0[28] -pin alu_inst|alu_out_s0_i__0 I0[28] -pin alu_inst|alu_out_s0_i__1 I0[28] -pin alu_inst|alu_out_s0_i__2 I0[28]
load net alu_inst|R_rs1[29] -attr @rip R_rs1[29] -attr @name R_rs1[29] -hierPin alu_inst R_rs1[29] -pin alu_inst|alu_out_s0_i I0[29] -pin alu_inst|alu_out_s0_i__0 I0[29] -pin alu_inst|alu_out_s0_i__1 I0[29] -pin alu_inst|alu_out_s0_i__2 I0[29]
load net alu_inst|R_rs1[2] -attr @rip R_rs1[2] -attr @name R_rs1[2] -hierPin alu_inst R_rs1[2] -pin alu_inst|alu_out_s0_i I0[2] -pin alu_inst|alu_out_s0_i__0 I0[2] -pin alu_inst|alu_out_s0_i__1 I0[2] -pin alu_inst|alu_out_s0_i__2 I0[2]
load net alu_inst|R_rs1[30] -attr @rip R_rs1[30] -attr @name R_rs1[30] -hierPin alu_inst R_rs1[30] -pin alu_inst|alu_out_s0_i I0[30] -pin alu_inst|alu_out_s0_i__0 I0[30] -pin alu_inst|alu_out_s0_i__1 I0[30] -pin alu_inst|alu_out_s0_i__2 I0[30]
load net alu_inst|R_rs1[31] -attr @rip R_rs1[31] -attr @name R_rs1[31] -hierPin alu_inst R_rs1[31] -pin alu_inst|alu_out_s0_i I0[31] -pin alu_inst|alu_out_s0_i__0 I0[31] -pin alu_inst|alu_out_s0_i__1 I0[31] -pin alu_inst|alu_out_s0_i__2 I0[31]
load net alu_inst|R_rs1[3] -attr @rip R_rs1[3] -attr @name R_rs1[3] -hierPin alu_inst R_rs1[3] -pin alu_inst|alu_out_s0_i I0[3] -pin alu_inst|alu_out_s0_i__0 I0[3] -pin alu_inst|alu_out_s0_i__1 I0[3] -pin alu_inst|alu_out_s0_i__2 I0[3]
load net alu_inst|R_rs1[4] -attr @rip R_rs1[4] -attr @name R_rs1[4] -hierPin alu_inst R_rs1[4] -pin alu_inst|alu_out_s0_i I0[4] -pin alu_inst|alu_out_s0_i__0 I0[4] -pin alu_inst|alu_out_s0_i__1 I0[4] -pin alu_inst|alu_out_s0_i__2 I0[4]
load net alu_inst|R_rs1[5] -attr @rip R_rs1[5] -attr @name R_rs1[5] -hierPin alu_inst R_rs1[5] -pin alu_inst|alu_out_s0_i I0[5] -pin alu_inst|alu_out_s0_i__0 I0[5] -pin alu_inst|alu_out_s0_i__1 I0[5] -pin alu_inst|alu_out_s0_i__2 I0[5]
load net alu_inst|R_rs1[6] -attr @rip R_rs1[6] -attr @name R_rs1[6] -hierPin alu_inst R_rs1[6] -pin alu_inst|alu_out_s0_i I0[6] -pin alu_inst|alu_out_s0_i__0 I0[6] -pin alu_inst|alu_out_s0_i__1 I0[6] -pin alu_inst|alu_out_s0_i__2 I0[6]
load net alu_inst|R_rs1[7] -attr @rip R_rs1[7] -attr @name R_rs1[7] -hierPin alu_inst R_rs1[7] -pin alu_inst|alu_out_s0_i I0[7] -pin alu_inst|alu_out_s0_i__0 I0[7] -pin alu_inst|alu_out_s0_i__1 I0[7] -pin alu_inst|alu_out_s0_i__2 I0[7]
load net alu_inst|R_rs1[8] -attr @rip R_rs1[8] -attr @name R_rs1[8] -hierPin alu_inst R_rs1[8] -pin alu_inst|alu_out_s0_i I0[8] -pin alu_inst|alu_out_s0_i__0 I0[8] -pin alu_inst|alu_out_s0_i__1 I0[8] -pin alu_inst|alu_out_s0_i__2 I0[8]
load net alu_inst|R_rs1[9] -attr @rip R_rs1[9] -attr @name R_rs1[9] -hierPin alu_inst R_rs1[9] -pin alu_inst|alu_out_s0_i I0[9] -pin alu_inst|alu_out_s0_i__0 I0[9] -pin alu_inst|alu_out_s0_i__1 I0[9] -pin alu_inst|alu_out_s0_i__2 I0[9]
load net alu_inst|R_rs2[0] -attr @rip R_rs2[0] -attr @name R_rs2[0] -hierPin alu_inst R_rs2[0] -pin alu_inst|op2_i I0[0]
load net alu_inst|R_rs2[10] -attr @rip R_rs2[10] -attr @name R_rs2[10] -hierPin alu_inst R_rs2[10] -pin alu_inst|op2_i I0[10]
load net alu_inst|R_rs2[11] -attr @rip R_rs2[11] -attr @name R_rs2[11] -hierPin alu_inst R_rs2[11] -pin alu_inst|op2_i I0[11]
load net alu_inst|R_rs2[12] -attr @rip R_rs2[12] -attr @name R_rs2[12] -hierPin alu_inst R_rs2[12] -pin alu_inst|op2_i I0[12]
load net alu_inst|R_rs2[13] -attr @rip R_rs2[13] -attr @name R_rs2[13] -hierPin alu_inst R_rs2[13] -pin alu_inst|op2_i I0[13]
load net alu_inst|R_rs2[14] -attr @rip R_rs2[14] -attr @name R_rs2[14] -hierPin alu_inst R_rs2[14] -pin alu_inst|op2_i I0[14]
load net alu_inst|R_rs2[15] -attr @rip R_rs2[15] -attr @name R_rs2[15] -hierPin alu_inst R_rs2[15] -pin alu_inst|op2_i I0[15]
load net alu_inst|R_rs2[16] -attr @rip R_rs2[16] -attr @name R_rs2[16] -hierPin alu_inst R_rs2[16] -pin alu_inst|op2_i I0[16]
load net alu_inst|R_rs2[17] -attr @rip R_rs2[17] -attr @name R_rs2[17] -hierPin alu_inst R_rs2[17] -pin alu_inst|op2_i I0[17]
load net alu_inst|R_rs2[18] -attr @rip R_rs2[18] -attr @name R_rs2[18] -hierPin alu_inst R_rs2[18] -pin alu_inst|op2_i I0[18]
load net alu_inst|R_rs2[19] -attr @rip R_rs2[19] -attr @name R_rs2[19] -hierPin alu_inst R_rs2[19] -pin alu_inst|op2_i I0[19]
load net alu_inst|R_rs2[1] -attr @rip R_rs2[1] -attr @name R_rs2[1] -hierPin alu_inst R_rs2[1] -pin alu_inst|op2_i I0[1]
load net alu_inst|R_rs2[20] -attr @rip R_rs2[20] -attr @name R_rs2[20] -hierPin alu_inst R_rs2[20] -pin alu_inst|op2_i I0[20]
load net alu_inst|R_rs2[21] -attr @rip R_rs2[21] -attr @name R_rs2[21] -hierPin alu_inst R_rs2[21] -pin alu_inst|op2_i I0[21]
load net alu_inst|R_rs2[22] -attr @rip R_rs2[22] -attr @name R_rs2[22] -hierPin alu_inst R_rs2[22] -pin alu_inst|op2_i I0[22]
load net alu_inst|R_rs2[23] -attr @rip R_rs2[23] -attr @name R_rs2[23] -hierPin alu_inst R_rs2[23] -pin alu_inst|op2_i I0[23]
load net alu_inst|R_rs2[24] -attr @rip R_rs2[24] -attr @name R_rs2[24] -hierPin alu_inst R_rs2[24] -pin alu_inst|op2_i I0[24]
load net alu_inst|R_rs2[25] -attr @rip R_rs2[25] -attr @name R_rs2[25] -hierPin alu_inst R_rs2[25] -pin alu_inst|op2_i I0[25]
load net alu_inst|R_rs2[26] -attr @rip R_rs2[26] -attr @name R_rs2[26] -hierPin alu_inst R_rs2[26] -pin alu_inst|op2_i I0[26]
load net alu_inst|R_rs2[27] -attr @rip R_rs2[27] -attr @name R_rs2[27] -hierPin alu_inst R_rs2[27] -pin alu_inst|op2_i I0[27]
load net alu_inst|R_rs2[28] -attr @rip R_rs2[28] -attr @name R_rs2[28] -hierPin alu_inst R_rs2[28] -pin alu_inst|op2_i I0[28]
load net alu_inst|R_rs2[29] -attr @rip R_rs2[29] -attr @name R_rs2[29] -hierPin alu_inst R_rs2[29] -pin alu_inst|op2_i I0[29]
load net alu_inst|R_rs2[2] -attr @rip R_rs2[2] -attr @name R_rs2[2] -hierPin alu_inst R_rs2[2] -pin alu_inst|op2_i I0[2]
load net alu_inst|R_rs2[30] -attr @rip R_rs2[30] -attr @name R_rs2[30] -hierPin alu_inst R_rs2[30] -pin alu_inst|op2_i I0[30]
load net alu_inst|R_rs2[31] -attr @rip R_rs2[31] -attr @name R_rs2[31] -hierPin alu_inst R_rs2[31] -pin alu_inst|op2_i I0[31]
load net alu_inst|R_rs2[3] -attr @rip R_rs2[3] -attr @name R_rs2[3] -hierPin alu_inst R_rs2[3] -pin alu_inst|op2_i I0[3]
load net alu_inst|R_rs2[4] -attr @rip R_rs2[4] -attr @name R_rs2[4] -hierPin alu_inst R_rs2[4] -pin alu_inst|op2_i I0[4]
load net alu_inst|R_rs2[5] -attr @rip R_rs2[5] -attr @name R_rs2[5] -hierPin alu_inst R_rs2[5] -pin alu_inst|op2_i I0[5]
load net alu_inst|R_rs2[6] -attr @rip R_rs2[6] -attr @name R_rs2[6] -hierPin alu_inst R_rs2[6] -pin alu_inst|op2_i I0[6]
load net alu_inst|R_rs2[7] -attr @rip R_rs2[7] -attr @name R_rs2[7] -hierPin alu_inst R_rs2[7] -pin alu_inst|op2_i I0[7]
load net alu_inst|R_rs2[8] -attr @rip R_rs2[8] -attr @name R_rs2[8] -hierPin alu_inst R_rs2[8] -pin alu_inst|op2_i I0[8]
load net alu_inst|R_rs2[9] -attr @rip R_rs2[9] -attr @name R_rs2[9] -hierPin alu_inst R_rs2[9] -pin alu_inst|op2_i I0[9]
load net alu_inst|alu_op[0] -attr @rip alu_op[0] -attr @name alu_op[0] -hierPin alu_inst alu_op[0] -pin alu_inst|alu_out_s_i S[0]
load net alu_inst|alu_op[1] -attr @rip alu_op[1] -attr @name alu_op[1] -hierPin alu_inst alu_op[1] -pin alu_inst|alu_out_s_i S[1]
load net alu_inst|alu_out[0] -attr @rip O[0] -attr @name alu_out[0] -hierPin alu_inst alu_out[0] -pin alu_inst|alu_out_s_i O[0] -pin alu_inst|is_zero_s_i A[0]
load net alu_inst|alu_out[10] -attr @rip O[10] -attr @name alu_out[10] -hierPin alu_inst alu_out[10] -pin alu_inst|alu_out_s_i O[10] -pin alu_inst|is_zero_s_i A[10]
load net alu_inst|alu_out[11] -attr @rip O[11] -attr @name alu_out[11] -hierPin alu_inst alu_out[11] -pin alu_inst|alu_out_s_i O[11] -pin alu_inst|is_zero_s_i A[11]
load net alu_inst|alu_out[12] -attr @rip O[12] -attr @name alu_out[12] -hierPin alu_inst alu_out[12] -pin alu_inst|alu_out_s_i O[12] -pin alu_inst|is_zero_s_i A[12]
load net alu_inst|alu_out[13] -attr @rip O[13] -attr @name alu_out[13] -hierPin alu_inst alu_out[13] -pin alu_inst|alu_out_s_i O[13] -pin alu_inst|is_zero_s_i A[13]
load net alu_inst|alu_out[14] -attr @rip O[14] -attr @name alu_out[14] -hierPin alu_inst alu_out[14] -pin alu_inst|alu_out_s_i O[14] -pin alu_inst|is_zero_s_i A[14]
load net alu_inst|alu_out[15] -attr @rip O[15] -attr @name alu_out[15] -hierPin alu_inst alu_out[15] -pin alu_inst|alu_out_s_i O[15] -pin alu_inst|is_zero_s_i A[15]
load net alu_inst|alu_out[16] -attr @rip O[16] -attr @name alu_out[16] -hierPin alu_inst alu_out[16] -pin alu_inst|alu_out_s_i O[16] -pin alu_inst|is_zero_s_i A[16]
load net alu_inst|alu_out[17] -attr @rip O[17] -attr @name alu_out[17] -hierPin alu_inst alu_out[17] -pin alu_inst|alu_out_s_i O[17] -pin alu_inst|is_zero_s_i A[17]
load net alu_inst|alu_out[18] -attr @rip O[18] -attr @name alu_out[18] -hierPin alu_inst alu_out[18] -pin alu_inst|alu_out_s_i O[18] -pin alu_inst|is_zero_s_i A[18]
load net alu_inst|alu_out[19] -attr @rip O[19] -attr @name alu_out[19] -hierPin alu_inst alu_out[19] -pin alu_inst|alu_out_s_i O[19] -pin alu_inst|is_zero_s_i A[19]
load net alu_inst|alu_out[1] -attr @rip O[1] -attr @name alu_out[1] -hierPin alu_inst alu_out[1] -pin alu_inst|alu_out_s_i O[1] -pin alu_inst|is_zero_s_i A[1]
load net alu_inst|alu_out[20] -attr @rip O[20] -attr @name alu_out[20] -hierPin alu_inst alu_out[20] -pin alu_inst|alu_out_s_i O[20] -pin alu_inst|is_zero_s_i A[20]
load net alu_inst|alu_out[21] -attr @rip O[21] -attr @name alu_out[21] -hierPin alu_inst alu_out[21] -pin alu_inst|alu_out_s_i O[21] -pin alu_inst|is_zero_s_i A[21]
load net alu_inst|alu_out[22] -attr @rip O[22] -attr @name alu_out[22] -hierPin alu_inst alu_out[22] -pin alu_inst|alu_out_s_i O[22] -pin alu_inst|is_zero_s_i A[22]
load net alu_inst|alu_out[23] -attr @rip O[23] -attr @name alu_out[23] -hierPin alu_inst alu_out[23] -pin alu_inst|alu_out_s_i O[23] -pin alu_inst|is_zero_s_i A[23]
load net alu_inst|alu_out[24] -attr @rip O[24] -attr @name alu_out[24] -hierPin alu_inst alu_out[24] -pin alu_inst|alu_out_s_i O[24] -pin alu_inst|is_zero_s_i A[24]
load net alu_inst|alu_out[25] -attr @rip O[25] -attr @name alu_out[25] -hierPin alu_inst alu_out[25] -pin alu_inst|alu_out_s_i O[25] -pin alu_inst|is_zero_s_i A[25]
load net alu_inst|alu_out[26] -attr @rip O[26] -attr @name alu_out[26] -hierPin alu_inst alu_out[26] -pin alu_inst|alu_out_s_i O[26] -pin alu_inst|is_zero_s_i A[26]
load net alu_inst|alu_out[27] -attr @rip O[27] -attr @name alu_out[27] -hierPin alu_inst alu_out[27] -pin alu_inst|alu_out_s_i O[27] -pin alu_inst|is_zero_s_i A[27]
load net alu_inst|alu_out[28] -attr @rip O[28] -attr @name alu_out[28] -hierPin alu_inst alu_out[28] -pin alu_inst|alu_out_s_i O[28] -pin alu_inst|is_zero_s_i A[28]
load net alu_inst|alu_out[29] -attr @rip O[29] -attr @name alu_out[29] -hierPin alu_inst alu_out[29] -pin alu_inst|alu_out_s_i O[29] -pin alu_inst|is_zero_s_i A[29]
load net alu_inst|alu_out[2] -attr @rip O[2] -attr @name alu_out[2] -hierPin alu_inst alu_out[2] -pin alu_inst|alu_out_s_i O[2] -pin alu_inst|is_zero_s_i A[2]
load net alu_inst|alu_out[30] -attr @rip O[30] -attr @name alu_out[30] -hierPin alu_inst alu_out[30] -pin alu_inst|alu_out_s_i O[30] -pin alu_inst|is_zero_s_i A[30]
load net alu_inst|alu_out[31] -attr @rip O[31] -attr @name alu_out[31] -hierPin alu_inst alu_out[31] -pin alu_inst|alu_out_s_i O[31] -pin alu_inst|is_zero_s_i A[31]
load net alu_inst|alu_out[3] -attr @rip O[3] -attr @name alu_out[3] -hierPin alu_inst alu_out[3] -pin alu_inst|alu_out_s_i O[3] -pin alu_inst|is_zero_s_i A[3]
load net alu_inst|alu_out[4] -attr @rip O[4] -attr @name alu_out[4] -hierPin alu_inst alu_out[4] -pin alu_inst|alu_out_s_i O[4] -pin alu_inst|is_zero_s_i A[4]
load net alu_inst|alu_out[5] -attr @rip O[5] -attr @name alu_out[5] -hierPin alu_inst alu_out[5] -pin alu_inst|alu_out_s_i O[5] -pin alu_inst|is_zero_s_i A[5]
load net alu_inst|alu_out[6] -attr @rip O[6] -attr @name alu_out[6] -hierPin alu_inst alu_out[6] -pin alu_inst|alu_out_s_i O[6] -pin alu_inst|is_zero_s_i A[6]
load net alu_inst|alu_out[7] -attr @rip O[7] -attr @name alu_out[7] -hierPin alu_inst alu_out[7] -pin alu_inst|alu_out_s_i O[7] -pin alu_inst|is_zero_s_i A[7]
load net alu_inst|alu_out[8] -attr @rip O[8] -attr @name alu_out[8] -hierPin alu_inst alu_out[8] -pin alu_inst|alu_out_s_i O[8] -pin alu_inst|is_zero_s_i A[8]
load net alu_inst|alu_out[9] -attr @rip O[9] -attr @name alu_out[9] -hierPin alu_inst alu_out[9] -pin alu_inst|alu_out_s_i O[9] -pin alu_inst|is_zero_s_i A[9]
load net alu_inst|alu_out_s0[0] -attr @rip O[0] -attr @name alu_out_s0[0] -pin alu_inst|alu_out_s0_i O[0] -pin alu_inst|alu_out_s_i I0[0]
load net alu_inst|alu_out_s0[10] -attr @rip O[10] -attr @name alu_out_s0[10] -pin alu_inst|alu_out_s0_i O[10] -pin alu_inst|alu_out_s_i I0[10]
load net alu_inst|alu_out_s0[11] -attr @rip O[11] -attr @name alu_out_s0[11] -pin alu_inst|alu_out_s0_i O[11] -pin alu_inst|alu_out_s_i I0[11]
load net alu_inst|alu_out_s0[12] -attr @rip O[12] -attr @name alu_out_s0[12] -pin alu_inst|alu_out_s0_i O[12] -pin alu_inst|alu_out_s_i I0[12]
load net alu_inst|alu_out_s0[13] -attr @rip O[13] -attr @name alu_out_s0[13] -pin alu_inst|alu_out_s0_i O[13] -pin alu_inst|alu_out_s_i I0[13]
load net alu_inst|alu_out_s0[14] -attr @rip O[14] -attr @name alu_out_s0[14] -pin alu_inst|alu_out_s0_i O[14] -pin alu_inst|alu_out_s_i I0[14]
load net alu_inst|alu_out_s0[15] -attr @rip O[15] -attr @name alu_out_s0[15] -pin alu_inst|alu_out_s0_i O[15] -pin alu_inst|alu_out_s_i I0[15]
load net alu_inst|alu_out_s0[16] -attr @rip O[16] -attr @name alu_out_s0[16] -pin alu_inst|alu_out_s0_i O[16] -pin alu_inst|alu_out_s_i I0[16]
load net alu_inst|alu_out_s0[17] -attr @rip O[17] -attr @name alu_out_s0[17] -pin alu_inst|alu_out_s0_i O[17] -pin alu_inst|alu_out_s_i I0[17]
load net alu_inst|alu_out_s0[18] -attr @rip O[18] -attr @name alu_out_s0[18] -pin alu_inst|alu_out_s0_i O[18] -pin alu_inst|alu_out_s_i I0[18]
load net alu_inst|alu_out_s0[19] -attr @rip O[19] -attr @name alu_out_s0[19] -pin alu_inst|alu_out_s0_i O[19] -pin alu_inst|alu_out_s_i I0[19]
load net alu_inst|alu_out_s0[1] -attr @rip O[1] -attr @name alu_out_s0[1] -pin alu_inst|alu_out_s0_i O[1] -pin alu_inst|alu_out_s_i I0[1]
load net alu_inst|alu_out_s0[20] -attr @rip O[20] -attr @name alu_out_s0[20] -pin alu_inst|alu_out_s0_i O[20] -pin alu_inst|alu_out_s_i I0[20]
load net alu_inst|alu_out_s0[21] -attr @rip O[21] -attr @name alu_out_s0[21] -pin alu_inst|alu_out_s0_i O[21] -pin alu_inst|alu_out_s_i I0[21]
load net alu_inst|alu_out_s0[22] -attr @rip O[22] -attr @name alu_out_s0[22] -pin alu_inst|alu_out_s0_i O[22] -pin alu_inst|alu_out_s_i I0[22]
load net alu_inst|alu_out_s0[23] -attr @rip O[23] -attr @name alu_out_s0[23] -pin alu_inst|alu_out_s0_i O[23] -pin alu_inst|alu_out_s_i I0[23]
load net alu_inst|alu_out_s0[24] -attr @rip O[24] -attr @name alu_out_s0[24] -pin alu_inst|alu_out_s0_i O[24] -pin alu_inst|alu_out_s_i I0[24]
load net alu_inst|alu_out_s0[25] -attr @rip O[25] -attr @name alu_out_s0[25] -pin alu_inst|alu_out_s0_i O[25] -pin alu_inst|alu_out_s_i I0[25]
load net alu_inst|alu_out_s0[26] -attr @rip O[26] -attr @name alu_out_s0[26] -pin alu_inst|alu_out_s0_i O[26] -pin alu_inst|alu_out_s_i I0[26]
load net alu_inst|alu_out_s0[27] -attr @rip O[27] -attr @name alu_out_s0[27] -pin alu_inst|alu_out_s0_i O[27] -pin alu_inst|alu_out_s_i I0[27]
load net alu_inst|alu_out_s0[28] -attr @rip O[28] -attr @name alu_out_s0[28] -pin alu_inst|alu_out_s0_i O[28] -pin alu_inst|alu_out_s_i I0[28]
load net alu_inst|alu_out_s0[29] -attr @rip O[29] -attr @name alu_out_s0[29] -pin alu_inst|alu_out_s0_i O[29] -pin alu_inst|alu_out_s_i I0[29]
load net alu_inst|alu_out_s0[2] -attr @rip O[2] -attr @name alu_out_s0[2] -pin alu_inst|alu_out_s0_i O[2] -pin alu_inst|alu_out_s_i I0[2]
load net alu_inst|alu_out_s0[30] -attr @rip O[30] -attr @name alu_out_s0[30] -pin alu_inst|alu_out_s0_i O[30] -pin alu_inst|alu_out_s_i I0[30]
load net alu_inst|alu_out_s0[31] -attr @rip O[31] -attr @name alu_out_s0[31] -pin alu_inst|alu_out_s0_i O[31] -pin alu_inst|alu_out_s_i I0[31]
load net alu_inst|alu_out_s0[3] -attr @rip O[3] -attr @name alu_out_s0[3] -pin alu_inst|alu_out_s0_i O[3] -pin alu_inst|alu_out_s_i I0[3]
load net alu_inst|alu_out_s0[4] -attr @rip O[4] -attr @name alu_out_s0[4] -pin alu_inst|alu_out_s0_i O[4] -pin alu_inst|alu_out_s_i I0[4]
load net alu_inst|alu_out_s0[5] -attr @rip O[5] -attr @name alu_out_s0[5] -pin alu_inst|alu_out_s0_i O[5] -pin alu_inst|alu_out_s_i I0[5]
load net alu_inst|alu_out_s0[6] -attr @rip O[6] -attr @name alu_out_s0[6] -pin alu_inst|alu_out_s0_i O[6] -pin alu_inst|alu_out_s_i I0[6]
load net alu_inst|alu_out_s0[7] -attr @rip O[7] -attr @name alu_out_s0[7] -pin alu_inst|alu_out_s0_i O[7] -pin alu_inst|alu_out_s_i I0[7]
load net alu_inst|alu_out_s0[8] -attr @rip O[8] -attr @name alu_out_s0[8] -pin alu_inst|alu_out_s0_i O[8] -pin alu_inst|alu_out_s_i I0[8]
load net alu_inst|alu_out_s0[9] -attr @rip O[9] -attr @name alu_out_s0[9] -pin alu_inst|alu_out_s0_i O[9] -pin alu_inst|alu_out_s_i I0[9]
load net alu_inst|alu_out_s0_i__0_n_0 -attr @rip O[31] -attr @name alu_out_s0_i__0_n_0 -pin alu_inst|alu_out_s0_i__0 O[31] -pin alu_inst|alu_out_s_i I1[31]
load net alu_inst|alu_out_s0_i__0_n_1 -attr @rip O[30] -attr @name alu_out_s0_i__0_n_1 -pin alu_inst|alu_out_s0_i__0 O[30] -pin alu_inst|alu_out_s_i I1[30]
load net alu_inst|alu_out_s0_i__0_n_10 -attr @rip O[21] -attr @name alu_out_s0_i__0_n_10 -pin alu_inst|alu_out_s0_i__0 O[21] -pin alu_inst|alu_out_s_i I1[21]
load net alu_inst|alu_out_s0_i__0_n_11 -attr @rip O[20] -attr @name alu_out_s0_i__0_n_11 -pin alu_inst|alu_out_s0_i__0 O[20] -pin alu_inst|alu_out_s_i I1[20]
load net alu_inst|alu_out_s0_i__0_n_12 -attr @rip O[19] -attr @name alu_out_s0_i__0_n_12 -pin alu_inst|alu_out_s0_i__0 O[19] -pin alu_inst|alu_out_s_i I1[19]
load net alu_inst|alu_out_s0_i__0_n_13 -attr @rip O[18] -attr @name alu_out_s0_i__0_n_13 -pin alu_inst|alu_out_s0_i__0 O[18] -pin alu_inst|alu_out_s_i I1[18]
load net alu_inst|alu_out_s0_i__0_n_14 -attr @rip O[17] -attr @name alu_out_s0_i__0_n_14 -pin alu_inst|alu_out_s0_i__0 O[17] -pin alu_inst|alu_out_s_i I1[17]
load net alu_inst|alu_out_s0_i__0_n_15 -attr @rip O[16] -attr @name alu_out_s0_i__0_n_15 -pin alu_inst|alu_out_s0_i__0 O[16] -pin alu_inst|alu_out_s_i I1[16]
load net alu_inst|alu_out_s0_i__0_n_16 -attr @rip O[15] -attr @name alu_out_s0_i__0_n_16 -pin alu_inst|alu_out_s0_i__0 O[15] -pin alu_inst|alu_out_s_i I1[15]
load net alu_inst|alu_out_s0_i__0_n_17 -attr @rip O[14] -attr @name alu_out_s0_i__0_n_17 -pin alu_inst|alu_out_s0_i__0 O[14] -pin alu_inst|alu_out_s_i I1[14]
load net alu_inst|alu_out_s0_i__0_n_18 -attr @rip O[13] -attr @name alu_out_s0_i__0_n_18 -pin alu_inst|alu_out_s0_i__0 O[13] -pin alu_inst|alu_out_s_i I1[13]
load net alu_inst|alu_out_s0_i__0_n_19 -attr @rip O[12] -attr @name alu_out_s0_i__0_n_19 -pin alu_inst|alu_out_s0_i__0 O[12] -pin alu_inst|alu_out_s_i I1[12]
load net alu_inst|alu_out_s0_i__0_n_2 -attr @rip O[29] -attr @name alu_out_s0_i__0_n_2 -pin alu_inst|alu_out_s0_i__0 O[29] -pin alu_inst|alu_out_s_i I1[29]
load net alu_inst|alu_out_s0_i__0_n_20 -attr @rip O[11] -attr @name alu_out_s0_i__0_n_20 -pin alu_inst|alu_out_s0_i__0 O[11] -pin alu_inst|alu_out_s_i I1[11]
load net alu_inst|alu_out_s0_i__0_n_21 -attr @rip O[10] -attr @name alu_out_s0_i__0_n_21 -pin alu_inst|alu_out_s0_i__0 O[10] -pin alu_inst|alu_out_s_i I1[10]
load net alu_inst|alu_out_s0_i__0_n_22 -attr @rip O[9] -attr @name alu_out_s0_i__0_n_22 -pin alu_inst|alu_out_s0_i__0 O[9] -pin alu_inst|alu_out_s_i I1[9]
load net alu_inst|alu_out_s0_i__0_n_23 -attr @rip O[8] -attr @name alu_out_s0_i__0_n_23 -pin alu_inst|alu_out_s0_i__0 O[8] -pin alu_inst|alu_out_s_i I1[8]
load net alu_inst|alu_out_s0_i__0_n_24 -attr @rip O[7] -attr @name alu_out_s0_i__0_n_24 -pin alu_inst|alu_out_s0_i__0 O[7] -pin alu_inst|alu_out_s_i I1[7]
load net alu_inst|alu_out_s0_i__0_n_25 -attr @rip O[6] -attr @name alu_out_s0_i__0_n_25 -pin alu_inst|alu_out_s0_i__0 O[6] -pin alu_inst|alu_out_s_i I1[6]
load net alu_inst|alu_out_s0_i__0_n_26 -attr @rip O[5] -attr @name alu_out_s0_i__0_n_26 -pin alu_inst|alu_out_s0_i__0 O[5] -pin alu_inst|alu_out_s_i I1[5]
load net alu_inst|alu_out_s0_i__0_n_27 -attr @rip O[4] -attr @name alu_out_s0_i__0_n_27 -pin alu_inst|alu_out_s0_i__0 O[4] -pin alu_inst|alu_out_s_i I1[4]
load net alu_inst|alu_out_s0_i__0_n_28 -attr @rip O[3] -attr @name alu_out_s0_i__0_n_28 -pin alu_inst|alu_out_s0_i__0 O[3] -pin alu_inst|alu_out_s_i I1[3]
load net alu_inst|alu_out_s0_i__0_n_29 -attr @rip O[2] -attr @name alu_out_s0_i__0_n_29 -pin alu_inst|alu_out_s0_i__0 O[2] -pin alu_inst|alu_out_s_i I1[2]
load net alu_inst|alu_out_s0_i__0_n_3 -attr @rip O[28] -attr @name alu_out_s0_i__0_n_3 -pin alu_inst|alu_out_s0_i__0 O[28] -pin alu_inst|alu_out_s_i I1[28]
load net alu_inst|alu_out_s0_i__0_n_30 -attr @rip O[1] -attr @name alu_out_s0_i__0_n_30 -pin alu_inst|alu_out_s0_i__0 O[1] -pin alu_inst|alu_out_s_i I1[1]
load net alu_inst|alu_out_s0_i__0_n_31 -attr @rip O[0] -attr @name alu_out_s0_i__0_n_31 -pin alu_inst|alu_out_s0_i__0 O[0] -pin alu_inst|alu_out_s_i I1[0]
load net alu_inst|alu_out_s0_i__0_n_4 -attr @rip O[27] -attr @name alu_out_s0_i__0_n_4 -pin alu_inst|alu_out_s0_i__0 O[27] -pin alu_inst|alu_out_s_i I1[27]
load net alu_inst|alu_out_s0_i__0_n_5 -attr @rip O[26] -attr @name alu_out_s0_i__0_n_5 -pin alu_inst|alu_out_s0_i__0 O[26] -pin alu_inst|alu_out_s_i I1[26]
load net alu_inst|alu_out_s0_i__0_n_6 -attr @rip O[25] -attr @name alu_out_s0_i__0_n_6 -pin alu_inst|alu_out_s0_i__0 O[25] -pin alu_inst|alu_out_s_i I1[25]
load net alu_inst|alu_out_s0_i__0_n_7 -attr @rip O[24] -attr @name alu_out_s0_i__0_n_7 -pin alu_inst|alu_out_s0_i__0 O[24] -pin alu_inst|alu_out_s_i I1[24]
load net alu_inst|alu_out_s0_i__0_n_8 -attr @rip O[23] -attr @name alu_out_s0_i__0_n_8 -pin alu_inst|alu_out_s0_i__0 O[23] -pin alu_inst|alu_out_s_i I1[23]
load net alu_inst|alu_out_s0_i__0_n_9 -attr @rip O[22] -attr @name alu_out_s0_i__0_n_9 -pin alu_inst|alu_out_s0_i__0 O[22] -pin alu_inst|alu_out_s_i I1[22]
load net alu_inst|alu_out_s0_i__1_n_0 -attr @rip O[31] -attr @name alu_out_s0_i__1_n_0 -pin alu_inst|alu_out_s0_i__1 O[31] -pin alu_inst|alu_out_s_i I2[31]
load net alu_inst|alu_out_s0_i__1_n_1 -attr @rip O[30] -attr @name alu_out_s0_i__1_n_1 -pin alu_inst|alu_out_s0_i__1 O[30] -pin alu_inst|alu_out_s_i I2[30]
load net alu_inst|alu_out_s0_i__1_n_10 -attr @rip O[21] -attr @name alu_out_s0_i__1_n_10 -pin alu_inst|alu_out_s0_i__1 O[21] -pin alu_inst|alu_out_s_i I2[21]
load net alu_inst|alu_out_s0_i__1_n_11 -attr @rip O[20] -attr @name alu_out_s0_i__1_n_11 -pin alu_inst|alu_out_s0_i__1 O[20] -pin alu_inst|alu_out_s_i I2[20]
load net alu_inst|alu_out_s0_i__1_n_12 -attr @rip O[19] -attr @name alu_out_s0_i__1_n_12 -pin alu_inst|alu_out_s0_i__1 O[19] -pin alu_inst|alu_out_s_i I2[19]
load net alu_inst|alu_out_s0_i__1_n_13 -attr @rip O[18] -attr @name alu_out_s0_i__1_n_13 -pin alu_inst|alu_out_s0_i__1 O[18] -pin alu_inst|alu_out_s_i I2[18]
load net alu_inst|alu_out_s0_i__1_n_14 -attr @rip O[17] -attr @name alu_out_s0_i__1_n_14 -pin alu_inst|alu_out_s0_i__1 O[17] -pin alu_inst|alu_out_s_i I2[17]
load net alu_inst|alu_out_s0_i__1_n_15 -attr @rip O[16] -attr @name alu_out_s0_i__1_n_15 -pin alu_inst|alu_out_s0_i__1 O[16] -pin alu_inst|alu_out_s_i I2[16]
load net alu_inst|alu_out_s0_i__1_n_16 -attr @rip O[15] -attr @name alu_out_s0_i__1_n_16 -pin alu_inst|alu_out_s0_i__1 O[15] -pin alu_inst|alu_out_s_i I2[15]
load net alu_inst|alu_out_s0_i__1_n_17 -attr @rip O[14] -attr @name alu_out_s0_i__1_n_17 -pin alu_inst|alu_out_s0_i__1 O[14] -pin alu_inst|alu_out_s_i I2[14]
load net alu_inst|alu_out_s0_i__1_n_18 -attr @rip O[13] -attr @name alu_out_s0_i__1_n_18 -pin alu_inst|alu_out_s0_i__1 O[13] -pin alu_inst|alu_out_s_i I2[13]
load net alu_inst|alu_out_s0_i__1_n_19 -attr @rip O[12] -attr @name alu_out_s0_i__1_n_19 -pin alu_inst|alu_out_s0_i__1 O[12] -pin alu_inst|alu_out_s_i I2[12]
load net alu_inst|alu_out_s0_i__1_n_2 -attr @rip O[29] -attr @name alu_out_s0_i__1_n_2 -pin alu_inst|alu_out_s0_i__1 O[29] -pin alu_inst|alu_out_s_i I2[29]
load net alu_inst|alu_out_s0_i__1_n_20 -attr @rip O[11] -attr @name alu_out_s0_i__1_n_20 -pin alu_inst|alu_out_s0_i__1 O[11] -pin alu_inst|alu_out_s_i I2[11]
load net alu_inst|alu_out_s0_i__1_n_21 -attr @rip O[10] -attr @name alu_out_s0_i__1_n_21 -pin alu_inst|alu_out_s0_i__1 O[10] -pin alu_inst|alu_out_s_i I2[10]
load net alu_inst|alu_out_s0_i__1_n_22 -attr @rip O[9] -attr @name alu_out_s0_i__1_n_22 -pin alu_inst|alu_out_s0_i__1 O[9] -pin alu_inst|alu_out_s_i I2[9]
load net alu_inst|alu_out_s0_i__1_n_23 -attr @rip O[8] -attr @name alu_out_s0_i__1_n_23 -pin alu_inst|alu_out_s0_i__1 O[8] -pin alu_inst|alu_out_s_i I2[8]
load net alu_inst|alu_out_s0_i__1_n_24 -attr @rip O[7] -attr @name alu_out_s0_i__1_n_24 -pin alu_inst|alu_out_s0_i__1 O[7] -pin alu_inst|alu_out_s_i I2[7]
load net alu_inst|alu_out_s0_i__1_n_25 -attr @rip O[6] -attr @name alu_out_s0_i__1_n_25 -pin alu_inst|alu_out_s0_i__1 O[6] -pin alu_inst|alu_out_s_i I2[6]
load net alu_inst|alu_out_s0_i__1_n_26 -attr @rip O[5] -attr @name alu_out_s0_i__1_n_26 -pin alu_inst|alu_out_s0_i__1 O[5] -pin alu_inst|alu_out_s_i I2[5]
load net alu_inst|alu_out_s0_i__1_n_27 -attr @rip O[4] -attr @name alu_out_s0_i__1_n_27 -pin alu_inst|alu_out_s0_i__1 O[4] -pin alu_inst|alu_out_s_i I2[4]
load net alu_inst|alu_out_s0_i__1_n_28 -attr @rip O[3] -attr @name alu_out_s0_i__1_n_28 -pin alu_inst|alu_out_s0_i__1 O[3] -pin alu_inst|alu_out_s_i I2[3]
load net alu_inst|alu_out_s0_i__1_n_29 -attr @rip O[2] -attr @name alu_out_s0_i__1_n_29 -pin alu_inst|alu_out_s0_i__1 O[2] -pin alu_inst|alu_out_s_i I2[2]
load net alu_inst|alu_out_s0_i__1_n_3 -attr @rip O[28] -attr @name alu_out_s0_i__1_n_3 -pin alu_inst|alu_out_s0_i__1 O[28] -pin alu_inst|alu_out_s_i I2[28]
load net alu_inst|alu_out_s0_i__1_n_30 -attr @rip O[1] -attr @name alu_out_s0_i__1_n_30 -pin alu_inst|alu_out_s0_i__1 O[1] -pin alu_inst|alu_out_s_i I2[1]
load net alu_inst|alu_out_s0_i__1_n_31 -attr @rip O[0] -attr @name alu_out_s0_i__1_n_31 -pin alu_inst|alu_out_s0_i__1 O[0] -pin alu_inst|alu_out_s_i I2[0]
load net alu_inst|alu_out_s0_i__1_n_4 -attr @rip O[27] -attr @name alu_out_s0_i__1_n_4 -pin alu_inst|alu_out_s0_i__1 O[27] -pin alu_inst|alu_out_s_i I2[27]
load net alu_inst|alu_out_s0_i__1_n_5 -attr @rip O[26] -attr @name alu_out_s0_i__1_n_5 -pin alu_inst|alu_out_s0_i__1 O[26] -pin alu_inst|alu_out_s_i I2[26]
load net alu_inst|alu_out_s0_i__1_n_6 -attr @rip O[25] -attr @name alu_out_s0_i__1_n_6 -pin alu_inst|alu_out_s0_i__1 O[25] -pin alu_inst|alu_out_s_i I2[25]
load net alu_inst|alu_out_s0_i__1_n_7 -attr @rip O[24] -attr @name alu_out_s0_i__1_n_7 -pin alu_inst|alu_out_s0_i__1 O[24] -pin alu_inst|alu_out_s_i I2[24]
load net alu_inst|alu_out_s0_i__1_n_8 -attr @rip O[23] -attr @name alu_out_s0_i__1_n_8 -pin alu_inst|alu_out_s0_i__1 O[23] -pin alu_inst|alu_out_s_i I2[23]
load net alu_inst|alu_out_s0_i__1_n_9 -attr @rip O[22] -attr @name alu_out_s0_i__1_n_9 -pin alu_inst|alu_out_s0_i__1 O[22] -pin alu_inst|alu_out_s_i I2[22]
load net alu_inst|alu_out_s0_i__2_n_0 -attr @rip O[31] -attr @name alu_out_s0_i__2_n_0 -pin alu_inst|alu_out_s0_i__2 O[31] -pin alu_inst|alu_out_s_i I3[31]
load net alu_inst|alu_out_s0_i__2_n_1 -attr @rip O[30] -attr @name alu_out_s0_i__2_n_1 -pin alu_inst|alu_out_s0_i__2 O[30] -pin alu_inst|alu_out_s_i I3[30]
load net alu_inst|alu_out_s0_i__2_n_10 -attr @rip O[21] -attr @name alu_out_s0_i__2_n_10 -pin alu_inst|alu_out_s0_i__2 O[21] -pin alu_inst|alu_out_s_i I3[21]
load net alu_inst|alu_out_s0_i__2_n_11 -attr @rip O[20] -attr @name alu_out_s0_i__2_n_11 -pin alu_inst|alu_out_s0_i__2 O[20] -pin alu_inst|alu_out_s_i I3[20]
load net alu_inst|alu_out_s0_i__2_n_12 -attr @rip O[19] -attr @name alu_out_s0_i__2_n_12 -pin alu_inst|alu_out_s0_i__2 O[19] -pin alu_inst|alu_out_s_i I3[19]
load net alu_inst|alu_out_s0_i__2_n_13 -attr @rip O[18] -attr @name alu_out_s0_i__2_n_13 -pin alu_inst|alu_out_s0_i__2 O[18] -pin alu_inst|alu_out_s_i I3[18]
load net alu_inst|alu_out_s0_i__2_n_14 -attr @rip O[17] -attr @name alu_out_s0_i__2_n_14 -pin alu_inst|alu_out_s0_i__2 O[17] -pin alu_inst|alu_out_s_i I3[17]
load net alu_inst|alu_out_s0_i__2_n_15 -attr @rip O[16] -attr @name alu_out_s0_i__2_n_15 -pin alu_inst|alu_out_s0_i__2 O[16] -pin alu_inst|alu_out_s_i I3[16]
load net alu_inst|alu_out_s0_i__2_n_16 -attr @rip O[15] -attr @name alu_out_s0_i__2_n_16 -pin alu_inst|alu_out_s0_i__2 O[15] -pin alu_inst|alu_out_s_i I3[15]
load net alu_inst|alu_out_s0_i__2_n_17 -attr @rip O[14] -attr @name alu_out_s0_i__2_n_17 -pin alu_inst|alu_out_s0_i__2 O[14] -pin alu_inst|alu_out_s_i I3[14]
load net alu_inst|alu_out_s0_i__2_n_18 -attr @rip O[13] -attr @name alu_out_s0_i__2_n_18 -pin alu_inst|alu_out_s0_i__2 O[13] -pin alu_inst|alu_out_s_i I3[13]
load net alu_inst|alu_out_s0_i__2_n_19 -attr @rip O[12] -attr @name alu_out_s0_i__2_n_19 -pin alu_inst|alu_out_s0_i__2 O[12] -pin alu_inst|alu_out_s_i I3[12]
load net alu_inst|alu_out_s0_i__2_n_2 -attr @rip O[29] -attr @name alu_out_s0_i__2_n_2 -pin alu_inst|alu_out_s0_i__2 O[29] -pin alu_inst|alu_out_s_i I3[29]
load net alu_inst|alu_out_s0_i__2_n_20 -attr @rip O[11] -attr @name alu_out_s0_i__2_n_20 -pin alu_inst|alu_out_s0_i__2 O[11] -pin alu_inst|alu_out_s_i I3[11]
load net alu_inst|alu_out_s0_i__2_n_21 -attr @rip O[10] -attr @name alu_out_s0_i__2_n_21 -pin alu_inst|alu_out_s0_i__2 O[10] -pin alu_inst|alu_out_s_i I3[10]
load net alu_inst|alu_out_s0_i__2_n_22 -attr @rip O[9] -attr @name alu_out_s0_i__2_n_22 -pin alu_inst|alu_out_s0_i__2 O[9] -pin alu_inst|alu_out_s_i I3[9]
load net alu_inst|alu_out_s0_i__2_n_23 -attr @rip O[8] -attr @name alu_out_s0_i__2_n_23 -pin alu_inst|alu_out_s0_i__2 O[8] -pin alu_inst|alu_out_s_i I3[8]
load net alu_inst|alu_out_s0_i__2_n_24 -attr @rip O[7] -attr @name alu_out_s0_i__2_n_24 -pin alu_inst|alu_out_s0_i__2 O[7] -pin alu_inst|alu_out_s_i I3[7]
load net alu_inst|alu_out_s0_i__2_n_25 -attr @rip O[6] -attr @name alu_out_s0_i__2_n_25 -pin alu_inst|alu_out_s0_i__2 O[6] -pin alu_inst|alu_out_s_i I3[6]
load net alu_inst|alu_out_s0_i__2_n_26 -attr @rip O[5] -attr @name alu_out_s0_i__2_n_26 -pin alu_inst|alu_out_s0_i__2 O[5] -pin alu_inst|alu_out_s_i I3[5]
load net alu_inst|alu_out_s0_i__2_n_27 -attr @rip O[4] -attr @name alu_out_s0_i__2_n_27 -pin alu_inst|alu_out_s0_i__2 O[4] -pin alu_inst|alu_out_s_i I3[4]
load net alu_inst|alu_out_s0_i__2_n_28 -attr @rip O[3] -attr @name alu_out_s0_i__2_n_28 -pin alu_inst|alu_out_s0_i__2 O[3] -pin alu_inst|alu_out_s_i I3[3]
load net alu_inst|alu_out_s0_i__2_n_29 -attr @rip O[2] -attr @name alu_out_s0_i__2_n_29 -pin alu_inst|alu_out_s0_i__2 O[2] -pin alu_inst|alu_out_s_i I3[2]
load net alu_inst|alu_out_s0_i__2_n_3 -attr @rip O[28] -attr @name alu_out_s0_i__2_n_3 -pin alu_inst|alu_out_s0_i__2 O[28] -pin alu_inst|alu_out_s_i I3[28]
load net alu_inst|alu_out_s0_i__2_n_30 -attr @rip O[1] -attr @name alu_out_s0_i__2_n_30 -pin alu_inst|alu_out_s0_i__2 O[1] -pin alu_inst|alu_out_s_i I3[1]
load net alu_inst|alu_out_s0_i__2_n_31 -attr @rip O[0] -attr @name alu_out_s0_i__2_n_31 -pin alu_inst|alu_out_s0_i__2 O[0] -pin alu_inst|alu_out_s_i I3[0]
load net alu_inst|alu_out_s0_i__2_n_4 -attr @rip O[27] -attr @name alu_out_s0_i__2_n_4 -pin alu_inst|alu_out_s0_i__2 O[27] -pin alu_inst|alu_out_s_i I3[27]
load net alu_inst|alu_out_s0_i__2_n_5 -attr @rip O[26] -attr @name alu_out_s0_i__2_n_5 -pin alu_inst|alu_out_s0_i__2 O[26] -pin alu_inst|alu_out_s_i I3[26]
load net alu_inst|alu_out_s0_i__2_n_6 -attr @rip O[25] -attr @name alu_out_s0_i__2_n_6 -pin alu_inst|alu_out_s0_i__2 O[25] -pin alu_inst|alu_out_s_i I3[25]
load net alu_inst|alu_out_s0_i__2_n_7 -attr @rip O[24] -attr @name alu_out_s0_i__2_n_7 -pin alu_inst|alu_out_s0_i__2 O[24] -pin alu_inst|alu_out_s_i I3[24]
load net alu_inst|alu_out_s0_i__2_n_8 -attr @rip O[23] -attr @name alu_out_s0_i__2_n_8 -pin alu_inst|alu_out_s0_i__2 O[23] -pin alu_inst|alu_out_s_i I3[23]
load net alu_inst|alu_out_s0_i__2_n_9 -attr @rip O[22] -attr @name alu_out_s0_i__2_n_9 -pin alu_inst|alu_out_s0_i__2 O[22] -pin alu_inst|alu_out_s_i I3[22]
load net alu_inst|is_zero -attr @name is_zero -hierPin alu_inst is_zero -pin alu_inst|is_zero_s_i O
netloc alu_inst|is_zero 1 4 1 NJ 228
load net alu_inst|op2[0] -attr @rip O[0] -attr @name op2[0] -pin alu_inst|alu_out_s0_i I1[0] -pin alu_inst|alu_out_s0_i__0 I1[0] -pin alu_inst|alu_out_s0_i__1 I1[0] -pin alu_inst|alu_out_s0_i__2 I1[0] -pin alu_inst|op2_i O[0]
load net alu_inst|op2[10] -attr @rip O[10] -attr @name op2[10] -pin alu_inst|alu_out_s0_i I1[10] -pin alu_inst|alu_out_s0_i__0 I1[10] -pin alu_inst|alu_out_s0_i__1 I1[10] -pin alu_inst|alu_out_s0_i__2 I1[10] -pin alu_inst|op2_i O[10]
load net alu_inst|op2[11] -attr @rip O[11] -attr @name op2[11] -pin alu_inst|alu_out_s0_i I1[11] -pin alu_inst|alu_out_s0_i__0 I1[11] -pin alu_inst|alu_out_s0_i__1 I1[11] -pin alu_inst|alu_out_s0_i__2 I1[11] -pin alu_inst|op2_i O[11]
load net alu_inst|op2[12] -attr @rip O[12] -attr @name op2[12] -pin alu_inst|alu_out_s0_i I1[12] -pin alu_inst|alu_out_s0_i__0 I1[12] -pin alu_inst|alu_out_s0_i__1 I1[12] -pin alu_inst|alu_out_s0_i__2 I1[12] -pin alu_inst|op2_i O[12]
load net alu_inst|op2[13] -attr @rip O[13] -attr @name op2[13] -pin alu_inst|alu_out_s0_i I1[13] -pin alu_inst|alu_out_s0_i__0 I1[13] -pin alu_inst|alu_out_s0_i__1 I1[13] -pin alu_inst|alu_out_s0_i__2 I1[13] -pin alu_inst|op2_i O[13]
load net alu_inst|op2[14] -attr @rip O[14] -attr @name op2[14] -pin alu_inst|alu_out_s0_i I1[14] -pin alu_inst|alu_out_s0_i__0 I1[14] -pin alu_inst|alu_out_s0_i__1 I1[14] -pin alu_inst|alu_out_s0_i__2 I1[14] -pin alu_inst|op2_i O[14]
load net alu_inst|op2[15] -attr @rip O[15] -attr @name op2[15] -pin alu_inst|alu_out_s0_i I1[15] -pin alu_inst|alu_out_s0_i__0 I1[15] -pin alu_inst|alu_out_s0_i__1 I1[15] -pin alu_inst|alu_out_s0_i__2 I1[15] -pin alu_inst|op2_i O[15]
load net alu_inst|op2[16] -attr @rip O[16] -attr @name op2[16] -pin alu_inst|alu_out_s0_i I1[16] -pin alu_inst|alu_out_s0_i__0 I1[16] -pin alu_inst|alu_out_s0_i__1 I1[16] -pin alu_inst|alu_out_s0_i__2 I1[16] -pin alu_inst|op2_i O[16]
load net alu_inst|op2[17] -attr @rip O[17] -attr @name op2[17] -pin alu_inst|alu_out_s0_i I1[17] -pin alu_inst|alu_out_s0_i__0 I1[17] -pin alu_inst|alu_out_s0_i__1 I1[17] -pin alu_inst|alu_out_s0_i__2 I1[17] -pin alu_inst|op2_i O[17]
load net alu_inst|op2[18] -attr @rip O[18] -attr @name op2[18] -pin alu_inst|alu_out_s0_i I1[18] -pin alu_inst|alu_out_s0_i__0 I1[18] -pin alu_inst|alu_out_s0_i__1 I1[18] -pin alu_inst|alu_out_s0_i__2 I1[18] -pin alu_inst|op2_i O[18]
load net alu_inst|op2[19] -attr @rip O[19] -attr @name op2[19] -pin alu_inst|alu_out_s0_i I1[19] -pin alu_inst|alu_out_s0_i__0 I1[19] -pin alu_inst|alu_out_s0_i__1 I1[19] -pin alu_inst|alu_out_s0_i__2 I1[19] -pin alu_inst|op2_i O[19]
load net alu_inst|op2[1] -attr @rip O[1] -attr @name op2[1] -pin alu_inst|alu_out_s0_i I1[1] -pin alu_inst|alu_out_s0_i__0 I1[1] -pin alu_inst|alu_out_s0_i__1 I1[1] -pin alu_inst|alu_out_s0_i__2 I1[1] -pin alu_inst|op2_i O[1]
load net alu_inst|op2[20] -attr @rip O[20] -attr @name op2[20] -pin alu_inst|alu_out_s0_i I1[20] -pin alu_inst|alu_out_s0_i__0 I1[20] -pin alu_inst|alu_out_s0_i__1 I1[20] -pin alu_inst|alu_out_s0_i__2 I1[20] -pin alu_inst|op2_i O[20]
load net alu_inst|op2[21] -attr @rip O[21] -attr @name op2[21] -pin alu_inst|alu_out_s0_i I1[21] -pin alu_inst|alu_out_s0_i__0 I1[21] -pin alu_inst|alu_out_s0_i__1 I1[21] -pin alu_inst|alu_out_s0_i__2 I1[21] -pin alu_inst|op2_i O[21]
load net alu_inst|op2[22] -attr @rip O[22] -attr @name op2[22] -pin alu_inst|alu_out_s0_i I1[22] -pin alu_inst|alu_out_s0_i__0 I1[22] -pin alu_inst|alu_out_s0_i__1 I1[22] -pin alu_inst|alu_out_s0_i__2 I1[22] -pin alu_inst|op2_i O[22]
load net alu_inst|op2[23] -attr @rip O[23] -attr @name op2[23] -pin alu_inst|alu_out_s0_i I1[23] -pin alu_inst|alu_out_s0_i__0 I1[23] -pin alu_inst|alu_out_s0_i__1 I1[23] -pin alu_inst|alu_out_s0_i__2 I1[23] -pin alu_inst|op2_i O[23]
load net alu_inst|op2[24] -attr @rip O[24] -attr @name op2[24] -pin alu_inst|alu_out_s0_i I1[24] -pin alu_inst|alu_out_s0_i__0 I1[24] -pin alu_inst|alu_out_s0_i__1 I1[24] -pin alu_inst|alu_out_s0_i__2 I1[24] -pin alu_inst|op2_i O[24]
load net alu_inst|op2[25] -attr @rip O[25] -attr @name op2[25] -pin alu_inst|alu_out_s0_i I1[25] -pin alu_inst|alu_out_s0_i__0 I1[25] -pin alu_inst|alu_out_s0_i__1 I1[25] -pin alu_inst|alu_out_s0_i__2 I1[25] -pin alu_inst|op2_i O[25]
load net alu_inst|op2[26] -attr @rip O[26] -attr @name op2[26] -pin alu_inst|alu_out_s0_i I1[26] -pin alu_inst|alu_out_s0_i__0 I1[26] -pin alu_inst|alu_out_s0_i__1 I1[26] -pin alu_inst|alu_out_s0_i__2 I1[26] -pin alu_inst|op2_i O[26]
load net alu_inst|op2[27] -attr @rip O[27] -attr @name op2[27] -pin alu_inst|alu_out_s0_i I1[27] -pin alu_inst|alu_out_s0_i__0 I1[27] -pin alu_inst|alu_out_s0_i__1 I1[27] -pin alu_inst|alu_out_s0_i__2 I1[27] -pin alu_inst|op2_i O[27]
load net alu_inst|op2[28] -attr @rip O[28] -attr @name op2[28] -pin alu_inst|alu_out_s0_i I1[28] -pin alu_inst|alu_out_s0_i__0 I1[28] -pin alu_inst|alu_out_s0_i__1 I1[28] -pin alu_inst|alu_out_s0_i__2 I1[28] -pin alu_inst|op2_i O[28]
load net alu_inst|op2[29] -attr @rip O[29] -attr @name op2[29] -pin alu_inst|alu_out_s0_i I1[29] -pin alu_inst|alu_out_s0_i__0 I1[29] -pin alu_inst|alu_out_s0_i__1 I1[29] -pin alu_inst|alu_out_s0_i__2 I1[29] -pin alu_inst|op2_i O[29]
load net alu_inst|op2[2] -attr @rip O[2] -attr @name op2[2] -pin alu_inst|alu_out_s0_i I1[2] -pin alu_inst|alu_out_s0_i__0 I1[2] -pin alu_inst|alu_out_s0_i__1 I1[2] -pin alu_inst|alu_out_s0_i__2 I1[2] -pin alu_inst|op2_i O[2]
load net alu_inst|op2[30] -attr @rip O[30] -attr @name op2[30] -pin alu_inst|alu_out_s0_i I1[30] -pin alu_inst|alu_out_s0_i__0 I1[30] -pin alu_inst|alu_out_s0_i__1 I1[30] -pin alu_inst|alu_out_s0_i__2 I1[30] -pin alu_inst|op2_i O[30]
load net alu_inst|op2[31] -attr @rip O[31] -attr @name op2[31] -pin alu_inst|alu_out_s0_i I1[31] -pin alu_inst|alu_out_s0_i__0 I1[31] -pin alu_inst|alu_out_s0_i__1 I1[31] -pin alu_inst|alu_out_s0_i__2 I1[31] -pin alu_inst|op2_i O[31]
load net alu_inst|op2[3] -attr @rip O[3] -attr @name op2[3] -pin alu_inst|alu_out_s0_i I1[3] -pin alu_inst|alu_out_s0_i__0 I1[3] -pin alu_inst|alu_out_s0_i__1 I1[3] -pin alu_inst|alu_out_s0_i__2 I1[3] -pin alu_inst|op2_i O[3]
load net alu_inst|op2[4] -attr @rip O[4] -attr @name op2[4] -pin alu_inst|alu_out_s0_i I1[4] -pin alu_inst|alu_out_s0_i__0 I1[4] -pin alu_inst|alu_out_s0_i__1 I1[4] -pin alu_inst|alu_out_s0_i__2 I1[4] -pin alu_inst|op2_i O[4]
load net alu_inst|op2[5] -attr @rip O[5] -attr @name op2[5] -pin alu_inst|alu_out_s0_i I1[5] -pin alu_inst|alu_out_s0_i__0 I1[5] -pin alu_inst|alu_out_s0_i__1 I1[5] -pin alu_inst|alu_out_s0_i__2 I1[5] -pin alu_inst|op2_i O[5]
load net alu_inst|op2[6] -attr @rip O[6] -attr @name op2[6] -pin alu_inst|alu_out_s0_i I1[6] -pin alu_inst|alu_out_s0_i__0 I1[6] -pin alu_inst|alu_out_s0_i__1 I1[6] -pin alu_inst|alu_out_s0_i__2 I1[6] -pin alu_inst|op2_i O[6]
load net alu_inst|op2[7] -attr @rip O[7] -attr @name op2[7] -pin alu_inst|alu_out_s0_i I1[7] -pin alu_inst|alu_out_s0_i__0 I1[7] -pin alu_inst|alu_out_s0_i__1 I1[7] -pin alu_inst|alu_out_s0_i__2 I1[7] -pin alu_inst|op2_i O[7]
load net alu_inst|op2[8] -attr @rip O[8] -attr @name op2[8] -pin alu_inst|alu_out_s0_i I1[8] -pin alu_inst|alu_out_s0_i__0 I1[8] -pin alu_inst|alu_out_s0_i__1 I1[8] -pin alu_inst|alu_out_s0_i__2 I1[8] -pin alu_inst|op2_i O[8]
load net alu_inst|op2[9] -attr @rip O[9] -attr @name op2[9] -pin alu_inst|alu_out_s0_i I1[9] -pin alu_inst|alu_out_s0_i__0 I1[9] -pin alu_inst|alu_out_s0_i__1 I1[9] -pin alu_inst|alu_out_s0_i__2 I1[9] -pin alu_inst|op2_i O[9]
load net alu_inst|op2_sel -attr @name op2_sel -hierPin alu_inst op2_sel -pin alu_inst|op2_i S
netloc alu_inst|op2_sel 1 0 1 2600 318n
load net alu_inst|sign_ext_imm[0] -attr @rip sign_ext_imm[0] -attr @name sign_ext_imm[0] -hierPin alu_inst sign_ext_imm[0] -pin alu_inst|op2_i I1[0]
load net alu_inst|sign_ext_imm[10] -attr @rip sign_ext_imm[10] -attr @name sign_ext_imm[10] -hierPin alu_inst sign_ext_imm[10] -pin alu_inst|op2_i I1[10]
load net alu_inst|sign_ext_imm[11] -attr @rip sign_ext_imm[11] -attr @name sign_ext_imm[11] -hierPin alu_inst sign_ext_imm[11] -pin alu_inst|op2_i I1[11]
load net alu_inst|sign_ext_imm[12] -attr @rip sign_ext_imm[12] -attr @name sign_ext_imm[12] -hierPin alu_inst sign_ext_imm[12] -pin alu_inst|op2_i I1[12]
load net alu_inst|sign_ext_imm[13] -attr @rip sign_ext_imm[13] -attr @name sign_ext_imm[13] -hierPin alu_inst sign_ext_imm[13] -pin alu_inst|op2_i I1[13]
load net alu_inst|sign_ext_imm[14] -attr @rip sign_ext_imm[14] -attr @name sign_ext_imm[14] -hierPin alu_inst sign_ext_imm[14] -pin alu_inst|op2_i I1[14]
load net alu_inst|sign_ext_imm[15] -attr @rip sign_ext_imm[15] -attr @name sign_ext_imm[15] -hierPin alu_inst sign_ext_imm[15] -pin alu_inst|op2_i I1[15]
load net alu_inst|sign_ext_imm[16] -attr @rip sign_ext_imm[16] -attr @name sign_ext_imm[16] -hierPin alu_inst sign_ext_imm[16] -pin alu_inst|op2_i I1[16]
load net alu_inst|sign_ext_imm[17] -attr @rip sign_ext_imm[17] -attr @name sign_ext_imm[17] -hierPin alu_inst sign_ext_imm[17] -pin alu_inst|op2_i I1[17]
load net alu_inst|sign_ext_imm[18] -attr @rip sign_ext_imm[18] -attr @name sign_ext_imm[18] -hierPin alu_inst sign_ext_imm[18] -pin alu_inst|op2_i I1[18]
load net alu_inst|sign_ext_imm[19] -attr @rip sign_ext_imm[19] -attr @name sign_ext_imm[19] -hierPin alu_inst sign_ext_imm[19] -pin alu_inst|op2_i I1[19]
load net alu_inst|sign_ext_imm[1] -attr @rip sign_ext_imm[1] -attr @name sign_ext_imm[1] -hierPin alu_inst sign_ext_imm[1] -pin alu_inst|op2_i I1[1]
load net alu_inst|sign_ext_imm[20] -attr @rip sign_ext_imm[20] -attr @name sign_ext_imm[20] -hierPin alu_inst sign_ext_imm[20] -pin alu_inst|op2_i I1[20]
load net alu_inst|sign_ext_imm[21] -attr @rip sign_ext_imm[21] -attr @name sign_ext_imm[21] -hierPin alu_inst sign_ext_imm[21] -pin alu_inst|op2_i I1[21]
load net alu_inst|sign_ext_imm[22] -attr @rip sign_ext_imm[22] -attr @name sign_ext_imm[22] -hierPin alu_inst sign_ext_imm[22] -pin alu_inst|op2_i I1[22]
load net alu_inst|sign_ext_imm[23] -attr @rip sign_ext_imm[23] -attr @name sign_ext_imm[23] -hierPin alu_inst sign_ext_imm[23] -pin alu_inst|op2_i I1[23]
load net alu_inst|sign_ext_imm[24] -attr @rip sign_ext_imm[24] -attr @name sign_ext_imm[24] -hierPin alu_inst sign_ext_imm[24] -pin alu_inst|op2_i I1[24]
load net alu_inst|sign_ext_imm[25] -attr @rip sign_ext_imm[25] -attr @name sign_ext_imm[25] -hierPin alu_inst sign_ext_imm[25] -pin alu_inst|op2_i I1[25]
load net alu_inst|sign_ext_imm[26] -attr @rip sign_ext_imm[26] -attr @name sign_ext_imm[26] -hierPin alu_inst sign_ext_imm[26] -pin alu_inst|op2_i I1[26]
load net alu_inst|sign_ext_imm[27] -attr @rip sign_ext_imm[27] -attr @name sign_ext_imm[27] -hierPin alu_inst sign_ext_imm[27] -pin alu_inst|op2_i I1[27]
load net alu_inst|sign_ext_imm[28] -attr @rip sign_ext_imm[28] -attr @name sign_ext_imm[28] -hierPin alu_inst sign_ext_imm[28] -pin alu_inst|op2_i I1[28]
load net alu_inst|sign_ext_imm[29] -attr @rip sign_ext_imm[29] -attr @name sign_ext_imm[29] -hierPin alu_inst sign_ext_imm[29] -pin alu_inst|op2_i I1[29]
load net alu_inst|sign_ext_imm[2] -attr @rip sign_ext_imm[2] -attr @name sign_ext_imm[2] -hierPin alu_inst sign_ext_imm[2] -pin alu_inst|op2_i I1[2]
load net alu_inst|sign_ext_imm[30] -attr @rip sign_ext_imm[30] -attr @name sign_ext_imm[30] -hierPin alu_inst sign_ext_imm[30] -pin alu_inst|op2_i I1[30]
load net alu_inst|sign_ext_imm[31] -attr @rip sign_ext_imm[31] -attr @name sign_ext_imm[31] -hierPin alu_inst sign_ext_imm[31] -pin alu_inst|op2_i I1[31]
load net alu_inst|sign_ext_imm[3] -attr @rip sign_ext_imm[3] -attr @name sign_ext_imm[3] -hierPin alu_inst sign_ext_imm[3] -pin alu_inst|op2_i I1[3]
load net alu_inst|sign_ext_imm[4] -attr @rip sign_ext_imm[4] -attr @name sign_ext_imm[4] -hierPin alu_inst sign_ext_imm[4] -pin alu_inst|op2_i I1[4]
load net alu_inst|sign_ext_imm[5] -attr @rip sign_ext_imm[5] -attr @name sign_ext_imm[5] -hierPin alu_inst sign_ext_imm[5] -pin alu_inst|op2_i I1[5]
load net alu_inst|sign_ext_imm[6] -attr @rip sign_ext_imm[6] -attr @name sign_ext_imm[6] -hierPin alu_inst sign_ext_imm[6] -pin alu_inst|op2_i I1[6]
load net alu_inst|sign_ext_imm[7] -attr @rip sign_ext_imm[7] -attr @name sign_ext_imm[7] -hierPin alu_inst sign_ext_imm[7] -pin alu_inst|op2_i I1[7]
load net alu_inst|sign_ext_imm[8] -attr @rip sign_ext_imm[8] -attr @name sign_ext_imm[8] -hierPin alu_inst sign_ext_imm[8] -pin alu_inst|op2_i I1[8]
load net alu_inst|sign_ext_imm[9] -attr @rip sign_ext_imm[9] -attr @name sign_ext_imm[9] -hierPin alu_inst sign_ext_imm[9] -pin alu_inst|op2_i I1[9]
load net wr_back_inst|alu_out[0] -attr @rip alu_out[0] -attr @name alu_out[0] -hierPin wr_back_inst alu_out[0] -pin wr_back_inst|wr_back_out_i I0[0]
load net wr_back_inst|alu_out[10] -attr @rip alu_out[10] -attr @name alu_out[10] -hierPin wr_back_inst alu_out[10] -pin wr_back_inst|wr_back_out_i I0[10]
load net wr_back_inst|alu_out[11] -attr @rip alu_out[11] -attr @name alu_out[11] -hierPin wr_back_inst alu_out[11] -pin wr_back_inst|wr_back_out_i I0[11]
load net wr_back_inst|alu_out[12] -attr @rip alu_out[12] -attr @name alu_out[12] -hierPin wr_back_inst alu_out[12] -pin wr_back_inst|wr_back_out_i I0[12]
load net wr_back_inst|alu_out[13] -attr @rip alu_out[13] -attr @name alu_out[13] -hierPin wr_back_inst alu_out[13] -pin wr_back_inst|wr_back_out_i I0[13]
load net wr_back_inst|alu_out[14] -attr @rip alu_out[14] -attr @name alu_out[14] -hierPin wr_back_inst alu_out[14] -pin wr_back_inst|wr_back_out_i I0[14]
load net wr_back_inst|alu_out[15] -attr @rip alu_out[15] -attr @name alu_out[15] -hierPin wr_back_inst alu_out[15] -pin wr_back_inst|wr_back_out_i I0[15]
load net wr_back_inst|alu_out[16] -attr @rip alu_out[16] -attr @name alu_out[16] -hierPin wr_back_inst alu_out[16] -pin wr_back_inst|wr_back_out_i I0[16]
load net wr_back_inst|alu_out[17] -attr @rip alu_out[17] -attr @name alu_out[17] -hierPin wr_back_inst alu_out[17] -pin wr_back_inst|wr_back_out_i I0[17]
load net wr_back_inst|alu_out[18] -attr @rip alu_out[18] -attr @name alu_out[18] -hierPin wr_back_inst alu_out[18] -pin wr_back_inst|wr_back_out_i I0[18]
load net wr_back_inst|alu_out[19] -attr @rip alu_out[19] -attr @name alu_out[19] -hierPin wr_back_inst alu_out[19] -pin wr_back_inst|wr_back_out_i I0[19]
load net wr_back_inst|alu_out[1] -attr @rip alu_out[1] -attr @name alu_out[1] -hierPin wr_back_inst alu_out[1] -pin wr_back_inst|wr_back_out_i I0[1]
load net wr_back_inst|alu_out[20] -attr @rip alu_out[20] -attr @name alu_out[20] -hierPin wr_back_inst alu_out[20] -pin wr_back_inst|wr_back_out_i I0[20]
load net wr_back_inst|alu_out[21] -attr @rip alu_out[21] -attr @name alu_out[21] -hierPin wr_back_inst alu_out[21] -pin wr_back_inst|wr_back_out_i I0[21]
load net wr_back_inst|alu_out[22] -attr @rip alu_out[22] -attr @name alu_out[22] -hierPin wr_back_inst alu_out[22] -pin wr_back_inst|wr_back_out_i I0[22]
load net wr_back_inst|alu_out[23] -attr @rip alu_out[23] -attr @name alu_out[23] -hierPin wr_back_inst alu_out[23] -pin wr_back_inst|wr_back_out_i I0[23]
load net wr_back_inst|alu_out[24] -attr @rip alu_out[24] -attr @name alu_out[24] -hierPin wr_back_inst alu_out[24] -pin wr_back_inst|wr_back_out_i I0[24]
load net wr_back_inst|alu_out[25] -attr @rip alu_out[25] -attr @name alu_out[25] -hierPin wr_back_inst alu_out[25] -pin wr_back_inst|wr_back_out_i I0[25]
load net wr_back_inst|alu_out[26] -attr @rip alu_out[26] -attr @name alu_out[26] -hierPin wr_back_inst alu_out[26] -pin wr_back_inst|wr_back_out_i I0[26]
load net wr_back_inst|alu_out[27] -attr @rip alu_out[27] -attr @name alu_out[27] -hierPin wr_back_inst alu_out[27] -pin wr_back_inst|wr_back_out_i I0[27]
load net wr_back_inst|alu_out[28] -attr @rip alu_out[28] -attr @name alu_out[28] -hierPin wr_back_inst alu_out[28] -pin wr_back_inst|wr_back_out_i I0[28]
load net wr_back_inst|alu_out[29] -attr @rip alu_out[29] -attr @name alu_out[29] -hierPin wr_back_inst alu_out[29] -pin wr_back_inst|wr_back_out_i I0[29]
load net wr_back_inst|alu_out[2] -attr @rip alu_out[2] -attr @name alu_out[2] -hierPin wr_back_inst alu_out[2] -pin wr_back_inst|wr_back_out_i I0[2]
load net wr_back_inst|alu_out[30] -attr @rip alu_out[30] -attr @name alu_out[30] -hierPin wr_back_inst alu_out[30] -pin wr_back_inst|wr_back_out_i I0[30]
load net wr_back_inst|alu_out[31] -attr @rip alu_out[31] -attr @name alu_out[31] -hierPin wr_back_inst alu_out[31] -pin wr_back_inst|wr_back_out_i I0[31]
load net wr_back_inst|alu_out[3] -attr @rip alu_out[3] -attr @name alu_out[3] -hierPin wr_back_inst alu_out[3] -pin wr_back_inst|wr_back_out_i I0[3]
load net wr_back_inst|alu_out[4] -attr @rip alu_out[4] -attr @name alu_out[4] -hierPin wr_back_inst alu_out[4] -pin wr_back_inst|wr_back_out_i I0[4]
load net wr_back_inst|alu_out[5] -attr @rip alu_out[5] -attr @name alu_out[5] -hierPin wr_back_inst alu_out[5] -pin wr_back_inst|wr_back_out_i I0[5]
load net wr_back_inst|alu_out[6] -attr @rip alu_out[6] -attr @name alu_out[6] -hierPin wr_back_inst alu_out[6] -pin wr_back_inst|wr_back_out_i I0[6]
load net wr_back_inst|alu_out[7] -attr @rip alu_out[7] -attr @name alu_out[7] -hierPin wr_back_inst alu_out[7] -pin wr_back_inst|wr_back_out_i I0[7]
load net wr_back_inst|alu_out[8] -attr @rip alu_out[8] -attr @name alu_out[8] -hierPin wr_back_inst alu_out[8] -pin wr_back_inst|wr_back_out_i I0[8]
load net wr_back_inst|alu_out[9] -attr @rip alu_out[9] -attr @name alu_out[9] -hierPin wr_back_inst alu_out[9] -pin wr_back_inst|wr_back_out_i I0[9]
load net wr_back_inst|pc_plus4[0] -attr @rip pc_plus4[0] -attr @name pc_plus4[0] -hierPin wr_back_inst pc_plus4[0] -pin wr_back_inst|wr_back_out_i I2[0]
load net wr_back_inst|pc_plus4[10] -attr @rip pc_plus4[10] -attr @name pc_plus4[10] -hierPin wr_back_inst pc_plus4[10] -pin wr_back_inst|wr_back_out_i I2[10]
load net wr_back_inst|pc_plus4[11] -attr @rip pc_plus4[11] -attr @name pc_plus4[11] -hierPin wr_back_inst pc_plus4[11] -pin wr_back_inst|wr_back_out_i I2[11]
load net wr_back_inst|pc_plus4[12] -attr @rip pc_plus4[12] -attr @name pc_plus4[12] -hierPin wr_back_inst pc_plus4[12] -pin wr_back_inst|wr_back_out_i I2[12]
load net wr_back_inst|pc_plus4[13] -attr @rip pc_plus4[13] -attr @name pc_plus4[13] -hierPin wr_back_inst pc_plus4[13] -pin wr_back_inst|wr_back_out_i I2[13]
load net wr_back_inst|pc_plus4[14] -attr @rip pc_plus4[14] -attr @name pc_plus4[14] -hierPin wr_back_inst pc_plus4[14] -pin wr_back_inst|wr_back_out_i I2[14]
load net wr_back_inst|pc_plus4[15] -attr @rip pc_plus4[15] -attr @name pc_plus4[15] -hierPin wr_back_inst pc_plus4[15] -pin wr_back_inst|wr_back_out_i I2[15]
load net wr_back_inst|pc_plus4[16] -attr @rip pc_plus4[16] -attr @name pc_plus4[16] -hierPin wr_back_inst pc_plus4[16] -pin wr_back_inst|wr_back_out_i I2[16]
load net wr_back_inst|pc_plus4[17] -attr @rip pc_plus4[17] -attr @name pc_plus4[17] -hierPin wr_back_inst pc_plus4[17] -pin wr_back_inst|wr_back_out_i I2[17]
load net wr_back_inst|pc_plus4[18] -attr @rip pc_plus4[18] -attr @name pc_plus4[18] -hierPin wr_back_inst pc_plus4[18] -pin wr_back_inst|wr_back_out_i I2[18]
load net wr_back_inst|pc_plus4[19] -attr @rip pc_plus4[19] -attr @name pc_plus4[19] -hierPin wr_back_inst pc_plus4[19] -pin wr_back_inst|wr_back_out_i I2[19]
load net wr_back_inst|pc_plus4[1] -attr @rip pc_plus4[1] -attr @name pc_plus4[1] -hierPin wr_back_inst pc_plus4[1] -pin wr_back_inst|wr_back_out_i I2[1]
load net wr_back_inst|pc_plus4[20] -attr @rip pc_plus4[20] -attr @name pc_plus4[20] -hierPin wr_back_inst pc_plus4[20] -pin wr_back_inst|wr_back_out_i I2[20]
load net wr_back_inst|pc_plus4[21] -attr @rip pc_plus4[21] -attr @name pc_plus4[21] -hierPin wr_back_inst pc_plus4[21] -pin wr_back_inst|wr_back_out_i I2[21]
load net wr_back_inst|pc_plus4[22] -attr @rip pc_plus4[22] -attr @name pc_plus4[22] -hierPin wr_back_inst pc_plus4[22] -pin wr_back_inst|wr_back_out_i I2[22]
load net wr_back_inst|pc_plus4[23] -attr @rip pc_plus4[23] -attr @name pc_plus4[23] -hierPin wr_back_inst pc_plus4[23] -pin wr_back_inst|wr_back_out_i I2[23]
load net wr_back_inst|pc_plus4[24] -attr @rip pc_plus4[24] -attr @name pc_plus4[24] -hierPin wr_back_inst pc_plus4[24] -pin wr_back_inst|wr_back_out_i I2[24]
load net wr_back_inst|pc_plus4[25] -attr @rip pc_plus4[25] -attr @name pc_plus4[25] -hierPin wr_back_inst pc_plus4[25] -pin wr_back_inst|wr_back_out_i I2[25]
load net wr_back_inst|pc_plus4[26] -attr @rip pc_plus4[26] -attr @name pc_plus4[26] -hierPin wr_back_inst pc_plus4[26] -pin wr_back_inst|wr_back_out_i I2[26]
load net wr_back_inst|pc_plus4[27] -attr @rip pc_plus4[27] -attr @name pc_plus4[27] -hierPin wr_back_inst pc_plus4[27] -pin wr_back_inst|wr_back_out_i I2[27]
load net wr_back_inst|pc_plus4[28] -attr @rip pc_plus4[28] -attr @name pc_plus4[28] -hierPin wr_back_inst pc_plus4[28] -pin wr_back_inst|wr_back_out_i I2[28]
load net wr_back_inst|pc_plus4[29] -attr @rip pc_plus4[29] -attr @name pc_plus4[29] -hierPin wr_back_inst pc_plus4[29] -pin wr_back_inst|wr_back_out_i I2[29]
load net wr_back_inst|pc_plus4[2] -attr @rip pc_plus4[2] -attr @name pc_plus4[2] -hierPin wr_back_inst pc_plus4[2] -pin wr_back_inst|wr_back_out_i I2[2]
load net wr_back_inst|pc_plus4[30] -attr @rip pc_plus4[30] -attr @name pc_plus4[30] -hierPin wr_back_inst pc_plus4[30] -pin wr_back_inst|wr_back_out_i I2[30]
load net wr_back_inst|pc_plus4[31] -attr @rip pc_plus4[31] -attr @name pc_plus4[31] -hierPin wr_back_inst pc_plus4[31] -pin wr_back_inst|wr_back_out_i I2[31]
load net wr_back_inst|pc_plus4[3] -attr @rip pc_plus4[3] -attr @name pc_plus4[3] -hierPin wr_back_inst pc_plus4[3] -pin wr_back_inst|wr_back_out_i I2[3]
load net wr_back_inst|pc_plus4[4] -attr @rip pc_plus4[4] -attr @name pc_plus4[4] -hierPin wr_back_inst pc_plus4[4] -pin wr_back_inst|wr_back_out_i I2[4]
load net wr_back_inst|pc_plus4[5] -attr @rip pc_plus4[5] -attr @name pc_plus4[5] -hierPin wr_back_inst pc_plus4[5] -pin wr_back_inst|wr_back_out_i I2[5]
load net wr_back_inst|pc_plus4[6] -attr @rip pc_plus4[6] -attr @name pc_plus4[6] -hierPin wr_back_inst pc_plus4[6] -pin wr_back_inst|wr_back_out_i I2[6]
load net wr_back_inst|pc_plus4[7] -attr @rip pc_plus4[7] -attr @name pc_plus4[7] -hierPin wr_back_inst pc_plus4[7] -pin wr_back_inst|wr_back_out_i I2[7]
load net wr_back_inst|pc_plus4[8] -attr @rip pc_plus4[8] -attr @name pc_plus4[8] -hierPin wr_back_inst pc_plus4[8] -pin wr_back_inst|wr_back_out_i I2[8]
load net wr_back_inst|pc_plus4[9] -attr @rip pc_plus4[9] -attr @name pc_plus4[9] -hierPin wr_back_inst pc_plus4[9] -pin wr_back_inst|wr_back_out_i I2[9]
load net wr_back_inst|wr_back_out[0] -attr @rip O[0] -attr @name wr_back_out[0] -hierPin wr_back_inst wr_back_out[0] -pin wr_back_inst|wr_back_out_i O[0]
load net wr_back_inst|wr_back_out[10] -attr @rip O[10] -attr @name wr_back_out[10] -hierPin wr_back_inst wr_back_out[10] -pin wr_back_inst|wr_back_out_i O[10]
load net wr_back_inst|wr_back_out[11] -attr @rip O[11] -attr @name wr_back_out[11] -hierPin wr_back_inst wr_back_out[11] -pin wr_back_inst|wr_back_out_i O[11]
load net wr_back_inst|wr_back_out[12] -attr @rip O[12] -attr @name wr_back_out[12] -hierPin wr_back_inst wr_back_out[12] -pin wr_back_inst|wr_back_out_i O[12]
load net wr_back_inst|wr_back_out[13] -attr @rip O[13] -attr @name wr_back_out[13] -hierPin wr_back_inst wr_back_out[13] -pin wr_back_inst|wr_back_out_i O[13]
load net wr_back_inst|wr_back_out[14] -attr @rip O[14] -attr @name wr_back_out[14] -hierPin wr_back_inst wr_back_out[14] -pin wr_back_inst|wr_back_out_i O[14]
load net wr_back_inst|wr_back_out[15] -attr @rip O[15] -attr @name wr_back_out[15] -hierPin wr_back_inst wr_back_out[15] -pin wr_back_inst|wr_back_out_i O[15]
load net wr_back_inst|wr_back_out[16] -attr @rip O[16] -attr @name wr_back_out[16] -hierPin wr_back_inst wr_back_out[16] -pin wr_back_inst|wr_back_out_i O[16]
load net wr_back_inst|wr_back_out[17] -attr @rip O[17] -attr @name wr_back_out[17] -hierPin wr_back_inst wr_back_out[17] -pin wr_back_inst|wr_back_out_i O[17]
load net wr_back_inst|wr_back_out[18] -attr @rip O[18] -attr @name wr_back_out[18] -hierPin wr_back_inst wr_back_out[18] -pin wr_back_inst|wr_back_out_i O[18]
load net wr_back_inst|wr_back_out[19] -attr @rip O[19] -attr @name wr_back_out[19] -hierPin wr_back_inst wr_back_out[19] -pin wr_back_inst|wr_back_out_i O[19]
load net wr_back_inst|wr_back_out[1] -attr @rip O[1] -attr @name wr_back_out[1] -hierPin wr_back_inst wr_back_out[1] -pin wr_back_inst|wr_back_out_i O[1]
load net wr_back_inst|wr_back_out[20] -attr @rip O[20] -attr @name wr_back_out[20] -hierPin wr_back_inst wr_back_out[20] -pin wr_back_inst|wr_back_out_i O[20]
load net wr_back_inst|wr_back_out[21] -attr @rip O[21] -attr @name wr_back_out[21] -hierPin wr_back_inst wr_back_out[21] -pin wr_back_inst|wr_back_out_i O[21]
load net wr_back_inst|wr_back_out[22] -attr @rip O[22] -attr @name wr_back_out[22] -hierPin wr_back_inst wr_back_out[22] -pin wr_back_inst|wr_back_out_i O[22]
load net wr_back_inst|wr_back_out[23] -attr @rip O[23] -attr @name wr_back_out[23] -hierPin wr_back_inst wr_back_out[23] -pin wr_back_inst|wr_back_out_i O[23]
load net wr_back_inst|wr_back_out[24] -attr @rip O[24] -attr @name wr_back_out[24] -hierPin wr_back_inst wr_back_out[24] -pin wr_back_inst|wr_back_out_i O[24]
load net wr_back_inst|wr_back_out[25] -attr @rip O[25] -attr @name wr_back_out[25] -hierPin wr_back_inst wr_back_out[25] -pin wr_back_inst|wr_back_out_i O[25]
load net wr_back_inst|wr_back_out[26] -attr @rip O[26] -attr @name wr_back_out[26] -hierPin wr_back_inst wr_back_out[26] -pin wr_back_inst|wr_back_out_i O[26]
load net wr_back_inst|wr_back_out[27] -attr @rip O[27] -attr @name wr_back_out[27] -hierPin wr_back_inst wr_back_out[27] -pin wr_back_inst|wr_back_out_i O[27]
load net wr_back_inst|wr_back_out[28] -attr @rip O[28] -attr @name wr_back_out[28] -hierPin wr_back_inst wr_back_out[28] -pin wr_back_inst|wr_back_out_i O[28]
load net wr_back_inst|wr_back_out[29] -attr @rip O[29] -attr @name wr_back_out[29] -hierPin wr_back_inst wr_back_out[29] -pin wr_back_inst|wr_back_out_i O[29]
load net wr_back_inst|wr_back_out[2] -attr @rip O[2] -attr @name wr_back_out[2] -hierPin wr_back_inst wr_back_out[2] -pin wr_back_inst|wr_back_out_i O[2]
load net wr_back_inst|wr_back_out[30] -attr @rip O[30] -attr @name wr_back_out[30] -hierPin wr_back_inst wr_back_out[30] -pin wr_back_inst|wr_back_out_i O[30]
load net wr_back_inst|wr_back_out[31] -attr @rip O[31] -attr @name wr_back_out[31] -hierPin wr_back_inst wr_back_out[31] -pin wr_back_inst|wr_back_out_i O[31]
load net wr_back_inst|wr_back_out[3] -attr @rip O[3] -attr @name wr_back_out[3] -hierPin wr_back_inst wr_back_out[3] -pin wr_back_inst|wr_back_out_i O[3]
load net wr_back_inst|wr_back_out[4] -attr @rip O[4] -attr @name wr_back_out[4] -hierPin wr_back_inst wr_back_out[4] -pin wr_back_inst|wr_back_out_i O[4]
load net wr_back_inst|wr_back_out[5] -attr @rip O[5] -attr @name wr_back_out[5] -hierPin wr_back_inst wr_back_out[5] -pin wr_back_inst|wr_back_out_i O[5]
load net wr_back_inst|wr_back_out[6] -attr @rip O[6] -attr @name wr_back_out[6] -hierPin wr_back_inst wr_back_out[6] -pin wr_back_inst|wr_back_out_i O[6]
load net wr_back_inst|wr_back_out[7] -attr @rip O[7] -attr @name wr_back_out[7] -hierPin wr_back_inst wr_back_out[7] -pin wr_back_inst|wr_back_out_i O[7]
load net wr_back_inst|wr_back_out[8] -attr @rip O[8] -attr @name wr_back_out[8] -hierPin wr_back_inst wr_back_out[8] -pin wr_back_inst|wr_back_out_i O[8]
load net wr_back_inst|wr_back_out[9] -attr @rip O[9] -attr @name wr_back_out[9] -hierPin wr_back_inst wr_back_out[9] -pin wr_back_inst|wr_back_out_i O[9]
load net wr_back_inst|wr_data_mem[0] -attr @rip wr_data_mem[0] -attr @name wr_data_mem[0] -hierPin wr_back_inst wr_data_mem[0] -pin wr_back_inst|wr_back_out_i I1[0]
load net wr_back_inst|wr_data_mem[10] -attr @rip wr_data_mem[10] -attr @name wr_data_mem[10] -hierPin wr_back_inst wr_data_mem[10] -pin wr_back_inst|wr_back_out_i I1[10]
load net wr_back_inst|wr_data_mem[11] -attr @rip wr_data_mem[11] -attr @name wr_data_mem[11] -hierPin wr_back_inst wr_data_mem[11] -pin wr_back_inst|wr_back_out_i I1[11]
load net wr_back_inst|wr_data_mem[12] -attr @rip wr_data_mem[12] -attr @name wr_data_mem[12] -hierPin wr_back_inst wr_data_mem[12] -pin wr_back_inst|wr_back_out_i I1[12]
load net wr_back_inst|wr_data_mem[13] -attr @rip wr_data_mem[13] -attr @name wr_data_mem[13] -hierPin wr_back_inst wr_data_mem[13] -pin wr_back_inst|wr_back_out_i I1[13]
load net wr_back_inst|wr_data_mem[14] -attr @rip wr_data_mem[14] -attr @name wr_data_mem[14] -hierPin wr_back_inst wr_data_mem[14] -pin wr_back_inst|wr_back_out_i I1[14]
load net wr_back_inst|wr_data_mem[15] -attr @rip wr_data_mem[15] -attr @name wr_data_mem[15] -hierPin wr_back_inst wr_data_mem[15] -pin wr_back_inst|wr_back_out_i I1[15]
load net wr_back_inst|wr_data_mem[16] -attr @rip wr_data_mem[16] -attr @name wr_data_mem[16] -hierPin wr_back_inst wr_data_mem[16] -pin wr_back_inst|wr_back_out_i I1[16]
load net wr_back_inst|wr_data_mem[17] -attr @rip wr_data_mem[17] -attr @name wr_data_mem[17] -hierPin wr_back_inst wr_data_mem[17] -pin wr_back_inst|wr_back_out_i I1[17]
load net wr_back_inst|wr_data_mem[18] -attr @rip wr_data_mem[18] -attr @name wr_data_mem[18] -hierPin wr_back_inst wr_data_mem[18] -pin wr_back_inst|wr_back_out_i I1[18]
load net wr_back_inst|wr_data_mem[19] -attr @rip wr_data_mem[19] -attr @name wr_data_mem[19] -hierPin wr_back_inst wr_data_mem[19] -pin wr_back_inst|wr_back_out_i I1[19]
load net wr_back_inst|wr_data_mem[1] -attr @rip wr_data_mem[1] -attr @name wr_data_mem[1] -hierPin wr_back_inst wr_data_mem[1] -pin wr_back_inst|wr_back_out_i I1[1]
load net wr_back_inst|wr_data_mem[20] -attr @rip wr_data_mem[20] -attr @name wr_data_mem[20] -hierPin wr_back_inst wr_data_mem[20] -pin wr_back_inst|wr_back_out_i I1[20]
load net wr_back_inst|wr_data_mem[21] -attr @rip wr_data_mem[21] -attr @name wr_data_mem[21] -hierPin wr_back_inst wr_data_mem[21] -pin wr_back_inst|wr_back_out_i I1[21]
load net wr_back_inst|wr_data_mem[22] -attr @rip wr_data_mem[22] -attr @name wr_data_mem[22] -hierPin wr_back_inst wr_data_mem[22] -pin wr_back_inst|wr_back_out_i I1[22]
load net wr_back_inst|wr_data_mem[23] -attr @rip wr_data_mem[23] -attr @name wr_data_mem[23] -hierPin wr_back_inst wr_data_mem[23] -pin wr_back_inst|wr_back_out_i I1[23]
load net wr_back_inst|wr_data_mem[24] -attr @rip wr_data_mem[24] -attr @name wr_data_mem[24] -hierPin wr_back_inst wr_data_mem[24] -pin wr_back_inst|wr_back_out_i I1[24]
load net wr_back_inst|wr_data_mem[25] -attr @rip wr_data_mem[25] -attr @name wr_data_mem[25] -hierPin wr_back_inst wr_data_mem[25] -pin wr_back_inst|wr_back_out_i I1[25]
load net wr_back_inst|wr_data_mem[26] -attr @rip wr_data_mem[26] -attr @name wr_data_mem[26] -hierPin wr_back_inst wr_data_mem[26] -pin wr_back_inst|wr_back_out_i I1[26]
load net wr_back_inst|wr_data_mem[27] -attr @rip wr_data_mem[27] -attr @name wr_data_mem[27] -hierPin wr_back_inst wr_data_mem[27] -pin wr_back_inst|wr_back_out_i I1[27]
load net wr_back_inst|wr_data_mem[28] -attr @rip wr_data_mem[28] -attr @name wr_data_mem[28] -hierPin wr_back_inst wr_data_mem[28] -pin wr_back_inst|wr_back_out_i I1[28]
load net wr_back_inst|wr_data_mem[29] -attr @rip wr_data_mem[29] -attr @name wr_data_mem[29] -hierPin wr_back_inst wr_data_mem[29] -pin wr_back_inst|wr_back_out_i I1[29]
load net wr_back_inst|wr_data_mem[2] -attr @rip wr_data_mem[2] -attr @name wr_data_mem[2] -hierPin wr_back_inst wr_data_mem[2] -pin wr_back_inst|wr_back_out_i I1[2]
load net wr_back_inst|wr_data_mem[30] -attr @rip wr_data_mem[30] -attr @name wr_data_mem[30] -hierPin wr_back_inst wr_data_mem[30] -pin wr_back_inst|wr_back_out_i I1[30]
load net wr_back_inst|wr_data_mem[31] -attr @rip wr_data_mem[31] -attr @name wr_data_mem[31] -hierPin wr_back_inst wr_data_mem[31] -pin wr_back_inst|wr_back_out_i I1[31]
load net wr_back_inst|wr_data_mem[3] -attr @rip wr_data_mem[3] -attr @name wr_data_mem[3] -hierPin wr_back_inst wr_data_mem[3] -pin wr_back_inst|wr_back_out_i I1[3]
load net wr_back_inst|wr_data_mem[4] -attr @rip wr_data_mem[4] -attr @name wr_data_mem[4] -hierPin wr_back_inst wr_data_mem[4] -pin wr_back_inst|wr_back_out_i I1[4]
load net wr_back_inst|wr_data_mem[5] -attr @rip wr_data_mem[5] -attr @name wr_data_mem[5] -hierPin wr_back_inst wr_data_mem[5] -pin wr_back_inst|wr_back_out_i I1[5]
load net wr_back_inst|wr_data_mem[6] -attr @rip wr_data_mem[6] -attr @name wr_data_mem[6] -hierPin wr_back_inst wr_data_mem[6] -pin wr_back_inst|wr_back_out_i I1[6]
load net wr_back_inst|wr_data_mem[7] -attr @rip wr_data_mem[7] -attr @name wr_data_mem[7] -hierPin wr_back_inst wr_data_mem[7] -pin wr_back_inst|wr_back_out_i I1[7]
load net wr_back_inst|wr_data_mem[8] -attr @rip wr_data_mem[8] -attr @name wr_data_mem[8] -hierPin wr_back_inst wr_data_mem[8] -pin wr_back_inst|wr_back_out_i I1[8]
load net wr_back_inst|wr_data_mem[9] -attr @rip wr_data_mem[9] -attr @name wr_data_mem[9] -hierPin wr_back_inst wr_data_mem[9] -pin wr_back_inst|wr_back_out_i I1[9]
load net wr_back_inst|wr_data_sel[0] -attr @rip wr_data_sel[0] -attr @name wr_data_sel[0] -hierPin wr_back_inst wr_data_sel[0] -pin wr_back_inst|wr_back_out_i S[0]
load net wr_back_inst|wr_data_sel[1] -attr @rip wr_data_sel[1] -attr @name wr_data_sel[1] -hierPin wr_back_inst wr_data_sel[1] -pin wr_back_inst|wr_back_out_i S[1]
load net instr_mem_inst|address_index[0] -attr @rip address_index[0] -attr @name address_index[0] -hierPin instr_mem_inst address_index[0] -pin instr_mem_inst|ins_i A[0]
load net instr_mem_inst|address_index[1] -attr @rip address_index[1] -attr @name address_index[1] -hierPin instr_mem_inst address_index[1] -pin instr_mem_inst|ins_i A[1]
load net instr_mem_inst|address_index[2] -attr @rip address_index[2] -attr @name address_index[2] -hierPin instr_mem_inst address_index[2] -pin instr_mem_inst|ins_i A[2]
load net instr_mem_inst|address_index[3] -attr @rip address_index[3] -attr @name address_index[3] -hierPin instr_mem_inst address_index[3] -pin instr_mem_inst|ins_i A[3]
load net instr_mem_inst|address_index[4] -attr @rip address_index[4] -attr @name address_index[4] -hierPin instr_mem_inst address_index[4] -pin instr_mem_inst|ins_i A[4]
load net instr_mem_inst|address_index[5] -attr @rip address_index[5] -attr @name address_index[5] -hierPin instr_mem_inst address_index[5] -pin instr_mem_inst|ins_i A[5]
load net instr_mem_inst|address_index[6] -attr @rip address_index[6] -attr @name address_index[6] -hierPin instr_mem_inst address_index[6] -pin instr_mem_inst|ins_i A[6]
load net instr_mem_inst|address_index[7] -attr @rip address_index[7] -attr @name address_index[7] -hierPin instr_mem_inst address_index[7] -pin instr_mem_inst|ins_i A[7]
load net instr_mem_inst|ins[0] -attr @rip O[0] -attr @name ins[0] -hierPin instr_mem_inst ins[0] -pin instr_mem_inst|ins_i O[0]
load net instr_mem_inst|ins[10] -attr @rip O[10] -attr @name ins[10] -hierPin instr_mem_inst ins[10] -pin instr_mem_inst|ins_i O[10]
load net instr_mem_inst|ins[11] -attr @rip O[11] -attr @name ins[11] -hierPin instr_mem_inst ins[11] -pin instr_mem_inst|ins_i O[11]
load net instr_mem_inst|ins[12] -attr @rip O[12] -attr @name ins[12] -hierPin instr_mem_inst ins[12] -pin instr_mem_inst|ins_i O[12]
load net instr_mem_inst|ins[13] -attr @rip O[13] -attr @name ins[13] -hierPin instr_mem_inst ins[13] -pin instr_mem_inst|ins_i O[13]
load net instr_mem_inst|ins[14] -attr @rip O[14] -attr @name ins[14] -hierPin instr_mem_inst ins[14] -pin instr_mem_inst|ins_i O[14]
load net instr_mem_inst|ins[15] -attr @rip O[15] -attr @name ins[15] -hierPin instr_mem_inst ins[15] -pin instr_mem_inst|ins_i O[15]
load net instr_mem_inst|ins[16] -attr @rip O[16] -attr @name ins[16] -hierPin instr_mem_inst ins[16] -pin instr_mem_inst|ins_i O[16]
load net instr_mem_inst|ins[17] -attr @rip O[17] -attr @name ins[17] -hierPin instr_mem_inst ins[17] -pin instr_mem_inst|ins_i O[17]
load net instr_mem_inst|ins[18] -attr @rip O[18] -attr @name ins[18] -hierPin instr_mem_inst ins[18] -pin instr_mem_inst|ins_i O[18]
load net instr_mem_inst|ins[19] -attr @rip O[19] -attr @name ins[19] -hierPin instr_mem_inst ins[19] -pin instr_mem_inst|ins_i O[19]
load net instr_mem_inst|ins[1] -attr @rip O[1] -attr @name ins[1] -hierPin instr_mem_inst ins[1] -pin instr_mem_inst|ins_i O[1]
load net instr_mem_inst|ins[20] -attr @rip O[20] -attr @name ins[20] -hierPin instr_mem_inst ins[20] -pin instr_mem_inst|ins_i O[20]
load net instr_mem_inst|ins[21] -attr @rip O[21] -attr @name ins[21] -hierPin instr_mem_inst ins[21] -pin instr_mem_inst|ins_i O[21]
load net instr_mem_inst|ins[22] -attr @rip O[22] -attr @name ins[22] -hierPin instr_mem_inst ins[22] -pin instr_mem_inst|ins_i O[22]
load net instr_mem_inst|ins[23] -attr @rip O[23] -attr @name ins[23] -hierPin instr_mem_inst ins[23] -pin instr_mem_inst|ins_i O[23]
load net instr_mem_inst|ins[24] -attr @rip O[24] -attr @name ins[24] -hierPin instr_mem_inst ins[24] -pin instr_mem_inst|ins_i O[24]
load net instr_mem_inst|ins[25] -attr @rip O[25] -attr @name ins[25] -hierPin instr_mem_inst ins[25] -pin instr_mem_inst|ins_i O[25]
load net instr_mem_inst|ins[26] -attr @rip O[26] -attr @name ins[26] -hierPin instr_mem_inst ins[26] -pin instr_mem_inst|ins_i O[26]
load net instr_mem_inst|ins[27] -attr @rip O[27] -attr @name ins[27] -hierPin instr_mem_inst ins[27] -pin instr_mem_inst|ins_i O[27]
load net instr_mem_inst|ins[28] -attr @rip O[28] -attr @name ins[28] -hierPin instr_mem_inst ins[28] -pin instr_mem_inst|ins_i O[28]
load net instr_mem_inst|ins[29] -attr @rip O[29] -attr @name ins[29] -hierPin instr_mem_inst ins[29] -pin instr_mem_inst|ins_i O[29]
load net instr_mem_inst|ins[2] -attr @rip O[2] -attr @name ins[2] -hierPin instr_mem_inst ins[2] -pin instr_mem_inst|ins_i O[2]
load net instr_mem_inst|ins[30] -attr @rip O[30] -attr @name ins[30] -hierPin instr_mem_inst ins[30] -pin instr_mem_inst|ins_i O[30]
load net instr_mem_inst|ins[31] -attr @rip O[31] -attr @name ins[31] -hierPin instr_mem_inst ins[31] -pin instr_mem_inst|ins_i O[31]
load net instr_mem_inst|ins[3] -attr @rip O[3] -attr @name ins[3] -hierPin instr_mem_inst ins[3] -pin instr_mem_inst|ins_i O[3]
load net instr_mem_inst|ins[4] -attr @rip O[4] -attr @name ins[4] -hierPin instr_mem_inst ins[4] -pin instr_mem_inst|ins_i O[4]
load net instr_mem_inst|ins[5] -attr @rip O[5] -attr @name ins[5] -hierPin instr_mem_inst ins[5] -pin instr_mem_inst|ins_i O[5]
load net instr_mem_inst|ins[6] -attr @rip O[6] -attr @name ins[6] -hierPin instr_mem_inst ins[6] -pin instr_mem_inst|ins_i O[6]
load net instr_mem_inst|ins[7] -attr @rip O[7] -attr @name ins[7] -hierPin instr_mem_inst ins[7] -pin instr_mem_inst|ins_i O[7]
load net instr_mem_inst|ins[8] -attr @rip O[8] -attr @name ins[8] -hierPin instr_mem_inst ins[8] -pin instr_mem_inst|ins_i O[8]
load net instr_mem_inst|ins[9] -attr @rip O[9] -attr @name ins[9] -hierPin instr_mem_inst ins[9] -pin instr_mem_inst|ins_i O[9]
load net main_control_inst|alu_oper_sel[0] -attr @rip(#000000) 0 -attr @name alu_oper_sel[0] -hierPin main_control_inst is_branch -hierPin main_control_inst alu_oper_sel[0] -pin main_control_inst|imm_sel0_i__0 I0 -pin main_control_inst|is_b_i O
load net main_control_inst|alu_oper_sel[1] -attr @rip(#000000) 1 -attr @name alu_oper_sel[1] -hierPin main_control_inst alu_oper_sel[1] -pin main_control_inst|is_r_i O -pin main_control_inst|wr_en0_i I0
load net main_control_inst|imm_sel[0] -attr @rip(#000000) 0 -attr @name imm_sel[0] -hierPin main_control_inst imm_sel[0] -pin main_control_inst|imm_sel0_i O
load net main_control_inst|imm_sel[1] -attr @rip(#000000) 1 -attr @name imm_sel[1] -hierPin main_control_inst imm_sel[1] -pin main_control_inst|imm_sel0_i__0 O
load net main_control_inst|opcode[0] -attr @rip(#000000) opcode[0] -attr @name opcode[0] -hierPin main_control_inst opcode[0] -pin main_control_inst|is_b_i A[0] -pin main_control_inst|is_i_i A[0] -pin main_control_inst|is_j_i A[0] -pin main_control_inst|is_r_i A[0] -pin main_control_inst|is_s_i A[0]
load net main_control_inst|opcode[1] -attr @rip(#000000) opcode[1] -attr @name opcode[1] -hierPin main_control_inst opcode[1] -pin main_control_inst|is_b_i A[1] -pin main_control_inst|is_i_i A[1] -pin main_control_inst|is_j_i A[1] -pin main_control_inst|is_r_i A[1] -pin main_control_inst|is_s_i A[1]
load net main_control_inst|opcode[2] -attr @rip(#000000) opcode[2] -attr @name opcode[2] -hierPin main_control_inst opcode[2] -pin main_control_inst|is_b_i A[2] -pin main_control_inst|is_i_i A[2] -pin main_control_inst|is_j_i A[2] -pin main_control_inst|is_r_i A[2] -pin main_control_inst|is_s_i A[2]
load net main_control_inst|opcode[3] -attr @rip(#000000) opcode[3] -attr @name opcode[3] -hierPin main_control_inst opcode[3] -pin main_control_inst|is_b_i A[3] -pin main_control_inst|is_i_i A[3] -pin main_control_inst|is_j_i A[3] -pin main_control_inst|is_r_i A[3] -pin main_control_inst|is_s_i A[3]
load net main_control_inst|opcode[4] -attr @rip(#000000) opcode[4] -attr @name opcode[4] -hierPin main_control_inst opcode[4] -pin main_control_inst|is_b_i A[4] -pin main_control_inst|is_i_i A[4] -pin main_control_inst|is_j_i A[4] -pin main_control_inst|is_r_i A[4] -pin main_control_inst|is_s_i A[4]
load net main_control_inst|opcode[5] -attr @rip(#000000) opcode[5] -attr @name opcode[5] -hierPin main_control_inst opcode[5] -pin main_control_inst|is_b_i A[5] -pin main_control_inst|is_i_i A[5] -pin main_control_inst|is_j_i A[5] -pin main_control_inst|is_r_i A[5] -pin main_control_inst|is_s_i A[5]
load net main_control_inst|opcode[6] -attr @rip(#000000) opcode[6] -attr @name opcode[6] -hierPin main_control_inst opcode[6] -pin main_control_inst|is_b_i A[6] -pin main_control_inst|is_i_i A[6] -pin main_control_inst|is_j_i A[6] -pin main_control_inst|is_r_i A[6] -pin main_control_inst|is_s_i A[6]
load net main_control_inst|oper2_sel -attr @name oper2_sel -hierPin main_control_inst oper2_sel -pin main_control_inst|oper2_sel_i O
netloc main_control_inst|oper2_sel 1 2 1 6450 288n
load net main_control_inst|wr_data_sel[0] -attr @rip(#000000) 0 -attr @name wr_data_sel[0] -hierPin main_control_inst wr_data_sel[0] -pin main_control_inst|is_i_i O -pin main_control_inst|oper2_sel_i I0 -pin main_control_inst|wr_en0_i I1
load net main_control_inst|wr_data_sel[1] -attr @rip(#000000) 1 -attr @name wr_data_sel[1] -hierPin main_control_inst is_jump -hierPin main_control_inst wr_data_sel[1] -pin main_control_inst|imm_sel0_i I1 -pin main_control_inst|imm_sel0_i__0 I1 -pin main_control_inst|is_j_i O -pin main_control_inst|wr_en_i I1
load net main_control_inst|wr_en -attr @name wr_en -hierPin main_control_inst wr_en -pin main_control_inst|wr_en_i O
netloc main_control_inst|wr_en 1 2 1 N 328
load net main_control_inst|wr_en0 -attr @name wr_en0 -pin main_control_inst|wr_en0_i O -pin main_control_inst|wr_en_i I0
netloc main_control_inst|wr_en0 1 1 1 6190 298n
load net main_control_inst|wr_mem_en -attr @name wr_mem_en -hierPin main_control_inst wr_mem_en -pin main_control_inst|imm_sel0_i I0 -pin main_control_inst|is_s_i O -pin main_control_inst|oper2_sel_i I1
netloc main_control_inst|wr_mem_en 1 1 2 6230 448 NJ
load net alu_control_inst|<const0> -ground -attr @name <const0> -pin alu_control_inst|alu_op_i I0[1] -pin alu_control_inst|alu_op_i I0[0] -pin alu_control_inst|alu_op_i I1[1] -pin alu_control_inst|alu_op_i I3[1] -pin alu_control_inst|alu_op_i I3[0] -pin alu_control_inst|alu_op_s_reg G[1]
load net alu_control_inst|<const1> -power -attr @rip 0 -attr @name <const1> -pin alu_control_inst|alu_op_i I1[0] -pin alu_control_inst|alu_op_s_reg G[0]
load net alu_control_inst|alu_op[0] -attr @rip O[0] -attr @name alu_op[0] -hierPin alu_control_inst alu_op[0] -pin alu_control_inst|alu_op_i O[0]
load net alu_control_inst|alu_op[1] -attr @rip O[1] -attr @name alu_op[1] -hierPin alu_control_inst alu_op[1] -pin alu_control_inst|alu_op_i O[1]
load net alu_control_inst|alu_op_s0 -attr @name alu_op_s0 -pin alu_control_inst|alu_op_s0_i O -pin alu_control_inst|alu_op_s_i I1
netloc alu_control_inst|alu_op_s0 1 1 1 N 378
load net alu_control_inst|alu_op_s[0] -attr @rip 0 -attr @name alu_op_s[0] -pin alu_control_inst|alu_op_s_i O -pin alu_control_inst|alu_op_s_reg D[0]
netloc alu_control_inst|alu_op_s[0] 1 2 1 7270 358n
load net alu_control_inst|alu_op_s_reg__0[0] -attr @rip Q[0] -attr @name alu_op_s_reg__0[0] -pin alu_control_inst|alu_op_i I2[0] -pin alu_control_inst|alu_op_s_reg Q[0]
netloc alu_control_inst|alu_op_s_reg__0[0] 1 3 1 7490 368n
load net alu_control_inst|alu_oper_sel[0] -attr @rip alu_oper_sel[0] -attr @name alu_oper_sel[0] -hierPin alu_control_inst alu_oper_sel[0] -pin alu_control_inst|alu_op_i S[0]
load net alu_control_inst|alu_oper_sel[1] -attr @rip alu_oper_sel[1] -attr @name alu_oper_sel[1] -hierPin alu_control_inst alu_oper_sel[1] -pin alu_control_inst|alu_op_i S[1]
load net alu_control_inst|ins[12] -attr @rip ins[12] -attr @name ins[12] -hierPin alu_control_inst ins[12] -pin alu_control_inst|alu_op_s0_i I0
load net alu_control_inst|ins[14] -attr @rip Q[1] -attr @name ins[14] -hierPin alu_control_inst ins[14] -pin alu_control_inst|alu_op_i I2[1] -pin alu_control_inst|alu_op_s_i S -pin alu_control_inst|alu_op_s_reg Q[1]
load net alu_control_inst|ins[30] -attr @rip ins[30] -attr @name ins[30] -hierPin alu_control_inst ins[30] -pin alu_control_inst|alu_op_s_i I0
load netBundle @alu_control_inst|alu_oper_sel 2 alu_control_inst|alu_oper_sel[1] alu_control_inst|alu_oper_sel[0] -autobundled
netbloc @alu_control_inst|alu_oper_sel 1 0 4 NJ 448 NJ 448 NJ 448 N
load netBundle @alu_control_inst|ins 3 alu_control_inst|ins[30] alu_control_inst|ins[14] alu_control_inst|ins[12] -autobundled
netbloc @alu_control_inst|ins 1 0 4 6890 418 7050 428N 7270 468 7510
load netBundle @alu_control_inst|alu_op 2 alu_control_inst|alu_op[1] alu_control_inst|alu_op[0] -autobundled
netbloc @alu_control_inst|alu_op 1 4 1 N 368
load netBundle @main_control_inst|opcode 7 main_control_inst|opcode[6] main_control_inst|opcode[5] main_control_inst|opcode[4] main_control_inst|opcode[3] main_control_inst|opcode[2] main_control_inst|opcode[1] main_control_inst|opcode[0] -autobundled
netbloc @main_control_inst|opcode 1 0 1 6010 108n
load netBundle @main_control_inst|alu_oper_sel 2 main_control_inst|alu_oper_sel[1] main_control_inst|alu_oper_sel[0] -autobundled
netbloc @main_control_inst|alu_oper_sel 1 0 3 6030 248 6190 178 6450
load netBundle @main_control_inst|imm_sel 2 main_control_inst|imm_sel[1] main_control_inst|imm_sel[0] -autobundled
netbloc @main_control_inst|imm_sel 1 2 1 6410 228n
load netBundle @main_control_inst|wr_data_sel 2 main_control_inst|wr_data_sel[1] main_control_inst|wr_data_sel[0] -autobundled
netbloc @main_control_inst|wr_data_sel 1 0 3 6030 348 6210 278 6430
load netBundle @instr_mem_inst|address_index 8 instr_mem_inst|address_index[7] instr_mem_inst|address_index[6] instr_mem_inst|address_index[5] instr_mem_inst|address_index[4] instr_mem_inst|address_index[3] instr_mem_inst|address_index[2] instr_mem_inst|address_index[1] instr_mem_inst|address_index[0] -autobundled
netbloc @instr_mem_inst|address_index 1 0 1 NJ 168
load netBundle @instr_mem_inst|ins 32 instr_mem_inst|ins[31] instr_mem_inst|ins[30] instr_mem_inst|ins[29] instr_mem_inst|ins[28] instr_mem_inst|ins[27] instr_mem_inst|ins[26] instr_mem_inst|ins[25] instr_mem_inst|ins[24] instr_mem_inst|ins[23] instr_mem_inst|ins[22] instr_mem_inst|ins[21] instr_mem_inst|ins[20] instr_mem_inst|ins[19] instr_mem_inst|ins[18] instr_mem_inst|ins[17] instr_mem_inst|ins[16] instr_mem_inst|ins[15] instr_mem_inst|ins[14] instr_mem_inst|ins[13] instr_mem_inst|ins[12] instr_mem_inst|ins[11] instr_mem_inst|ins[10] instr_mem_inst|ins[9] instr_mem_inst|ins[8] instr_mem_inst|ins[7] instr_mem_inst|ins[6] instr_mem_inst|ins[5] instr_mem_inst|ins[4] instr_mem_inst|ins[3] instr_mem_inst|ins[2] instr_mem_inst|ins[1] instr_mem_inst|ins[0] -autobundled
netbloc @instr_mem_inst|ins 1 1 1 NJ 168
load netBundle @wr_back_inst|alu_out 32 wr_back_inst|alu_out[31] wr_back_inst|alu_out[30] wr_back_inst|alu_out[29] wr_back_inst|alu_out[28] wr_back_inst|alu_out[27] wr_back_inst|alu_out[26] wr_back_inst|alu_out[25] wr_back_inst|alu_out[24] wr_back_inst|alu_out[23] wr_back_inst|alu_out[22] wr_back_inst|alu_out[21] wr_back_inst|alu_out[20] wr_back_inst|alu_out[19] wr_back_inst|alu_out[18] wr_back_inst|alu_out[17] wr_back_inst|alu_out[16] wr_back_inst|alu_out[15] wr_back_inst|alu_out[14] wr_back_inst|alu_out[13] wr_back_inst|alu_out[12] wr_back_inst|alu_out[11] wr_back_inst|alu_out[10] wr_back_inst|alu_out[9] wr_back_inst|alu_out[8] wr_back_inst|alu_out[7] wr_back_inst|alu_out[6] wr_back_inst|alu_out[5] wr_back_inst|alu_out[4] wr_back_inst|alu_out[3] wr_back_inst|alu_out[2] wr_back_inst|alu_out[1] wr_back_inst|alu_out[0] -autobundled
netbloc @wr_back_inst|alu_out 1 0 1 N 128
load netBundle @wr_back_inst|pc_plus4 32 wr_back_inst|pc_plus4[31] wr_back_inst|pc_plus4[30] wr_back_inst|pc_plus4[29] wr_back_inst|pc_plus4[28] wr_back_inst|pc_plus4[27] wr_back_inst|pc_plus4[26] wr_back_inst|pc_plus4[25] wr_back_inst|pc_plus4[24] wr_back_inst|pc_plus4[23] wr_back_inst|pc_plus4[22] wr_back_inst|pc_plus4[21] wr_back_inst|pc_plus4[20] wr_back_inst|pc_plus4[19] wr_back_inst|pc_plus4[18] wr_back_inst|pc_plus4[17] wr_back_inst|pc_plus4[16] wr_back_inst|pc_plus4[15] wr_back_inst|pc_plus4[14] wr_back_inst|pc_plus4[13] wr_back_inst|pc_plus4[12] wr_back_inst|pc_plus4[11] wr_back_inst|pc_plus4[10] wr_back_inst|pc_plus4[9] wr_back_inst|pc_plus4[8] wr_back_inst|pc_plus4[7] wr_back_inst|pc_plus4[6] wr_back_inst|pc_plus4[5] wr_back_inst|pc_plus4[4] wr_back_inst|pc_plus4[3] wr_back_inst|pc_plus4[2] wr_back_inst|pc_plus4[1] wr_back_inst|pc_plus4[0] -autobundled
netbloc @wr_back_inst|pc_plus4 1 0 1 800 148n
load netBundle @wr_back_inst|wr_data_mem 32 wr_back_inst|wr_data_mem[31] wr_back_inst|wr_data_mem[30] wr_back_inst|wr_data_mem[29] wr_back_inst|wr_data_mem[28] wr_back_inst|wr_data_mem[27] wr_back_inst|wr_data_mem[26] wr_back_inst|wr_data_mem[25] wr_back_inst|wr_data_mem[24] wr_back_inst|wr_data_mem[23] wr_back_inst|wr_data_mem[22] wr_back_inst|wr_data_mem[21] wr_back_inst|wr_data_mem[20] wr_back_inst|wr_data_mem[19] wr_back_inst|wr_data_mem[18] wr_back_inst|wr_data_mem[17] wr_back_inst|wr_data_mem[16] wr_back_inst|wr_data_mem[15] wr_back_inst|wr_data_mem[14] wr_back_inst|wr_data_mem[13] wr_back_inst|wr_data_mem[12] wr_back_inst|wr_data_mem[11] wr_back_inst|wr_data_mem[10] wr_back_inst|wr_data_mem[9] wr_back_inst|wr_data_mem[8] wr_back_inst|wr_data_mem[7] wr_back_inst|wr_data_mem[6] wr_back_inst|wr_data_mem[5] wr_back_inst|wr_data_mem[4] wr_back_inst|wr_data_mem[3] wr_back_inst|wr_data_mem[2] wr_back_inst|wr_data_mem[1] wr_back_inst|wr_data_mem[0] -autobundled
netbloc @wr_back_inst|wr_data_mem 1 0 1 820 148n
load netBundle @wr_back_inst|wr_data_sel 2 wr_back_inst|wr_data_sel[1] wr_back_inst|wr_data_sel[0] -autobundled
netbloc @wr_back_inst|wr_data_sel 1 0 1 N 218
load netBundle @wr_back_inst|wr_back_out 32 wr_back_inst|wr_back_out[31] wr_back_inst|wr_back_out[30] wr_back_inst|wr_back_out[29] wr_back_inst|wr_back_out[28] wr_back_inst|wr_back_out[27] wr_back_inst|wr_back_out[26] wr_back_inst|wr_back_out[25] wr_back_inst|wr_back_out[24] wr_back_inst|wr_back_out[23] wr_back_inst|wr_back_out[22] wr_back_inst|wr_back_out[21] wr_back_inst|wr_back_out[20] wr_back_inst|wr_back_out[19] wr_back_inst|wr_back_out[18] wr_back_inst|wr_back_out[17] wr_back_inst|wr_back_out[16] wr_back_inst|wr_back_out[15] wr_back_inst|wr_back_out[14] wr_back_inst|wr_back_out[13] wr_back_inst|wr_back_out[12] wr_back_inst|wr_back_out[11] wr_back_inst|wr_back_out[10] wr_back_inst|wr_back_out[9] wr_back_inst|wr_back_out[8] wr_back_inst|wr_back_out[7] wr_back_inst|wr_back_out[6] wr_back_inst|wr_back_out[5] wr_back_inst|wr_back_out[4] wr_back_inst|wr_back_out[3] wr_back_inst|wr_back_out[2] wr_back_inst|wr_back_out[1] wr_back_inst|wr_back_out[0] -autobundled
netbloc @wr_back_inst|wr_back_out 1 1 1 N 148
load netBundle @alu_inst|R_rs1 32 alu_inst|R_rs1[31] alu_inst|R_rs1[30] alu_inst|R_rs1[29] alu_inst|R_rs1[28] alu_inst|R_rs1[27] alu_inst|R_rs1[26] alu_inst|R_rs1[25] alu_inst|R_rs1[24] alu_inst|R_rs1[23] alu_inst|R_rs1[22] alu_inst|R_rs1[21] alu_inst|R_rs1[20] alu_inst|R_rs1[19] alu_inst|R_rs1[18] alu_inst|R_rs1[17] alu_inst|R_rs1[16] alu_inst|R_rs1[15] alu_inst|R_rs1[14] alu_inst|R_rs1[13] alu_inst|R_rs1[12] alu_inst|R_rs1[11] alu_inst|R_rs1[10] alu_inst|R_rs1[9] alu_inst|R_rs1[8] alu_inst|R_rs1[7] alu_inst|R_rs1[6] alu_inst|R_rs1[5] alu_inst|R_rs1[4] alu_inst|R_rs1[3] alu_inst|R_rs1[2] alu_inst|R_rs1[1] alu_inst|R_rs1[0] -autobundled
netbloc @alu_inst|R_rs1 1 0 2 NJ 118 2870
load netBundle @alu_inst|R_rs2 32 alu_inst|R_rs2[31] alu_inst|R_rs2[30] alu_inst|R_rs2[29] alu_inst|R_rs2[28] alu_inst|R_rs2[27] alu_inst|R_rs2[26] alu_inst|R_rs2[25] alu_inst|R_rs2[24] alu_inst|R_rs2[23] alu_inst|R_rs2[22] alu_inst|R_rs2[21] alu_inst|R_rs2[20] alu_inst|R_rs2[19] alu_inst|R_rs2[18] alu_inst|R_rs2[17] alu_inst|R_rs2[16] alu_inst|R_rs2[15] alu_inst|R_rs2[14] alu_inst|R_rs2[13] alu_inst|R_rs2[12] alu_inst|R_rs2[11] alu_inst|R_rs2[10] alu_inst|R_rs2[9] alu_inst|R_rs2[8] alu_inst|R_rs2[7] alu_inst|R_rs2[6] alu_inst|R_rs2[5] alu_inst|R_rs2[4] alu_inst|R_rs2[3] alu_inst|R_rs2[2] alu_inst|R_rs2[1] alu_inst|R_rs2[0] -autobundled
netbloc @alu_inst|R_rs2 1 0 1 2620 248n
load netBundle @alu_inst|alu_op 2 alu_inst|alu_op[1] alu_inst|alu_op[0] -autobundled
netbloc @alu_inst|alu_op 1 0 3 NJ 268 NJ 268 3140
load netBundle @alu_inst|sign_ext_imm 32 alu_inst|sign_ext_imm[31] alu_inst|sign_ext_imm[30] alu_inst|sign_ext_imm[29] alu_inst|sign_ext_imm[28] alu_inst|sign_ext_imm[27] alu_inst|sign_ext_imm[26] alu_inst|sign_ext_imm[25] alu_inst|sign_ext_imm[24] alu_inst|sign_ext_imm[23] alu_inst|sign_ext_imm[22] alu_inst|sign_ext_imm[21] alu_inst|sign_ext_imm[20] alu_inst|sign_ext_imm[19] alu_inst|sign_ext_imm[18] alu_inst|sign_ext_imm[17] alu_inst|sign_ext_imm[16] alu_inst|sign_ext_imm[15] alu_inst|sign_ext_imm[14] alu_inst|sign_ext_imm[13] alu_inst|sign_ext_imm[12] alu_inst|sign_ext_imm[11] alu_inst|sign_ext_imm[10] alu_inst|sign_ext_imm[9] alu_inst|sign_ext_imm[8] alu_inst|sign_ext_imm[7] alu_inst|sign_ext_imm[6] alu_inst|sign_ext_imm[5] alu_inst|sign_ext_imm[4] alu_inst|sign_ext_imm[3] alu_inst|sign_ext_imm[2] alu_inst|sign_ext_imm[1] alu_inst|sign_ext_imm[0] -autobundled
netbloc @alu_inst|sign_ext_imm 1 0 1 N 338
load netBundle @alu_inst|alu_out_s0 32 alu_inst|alu_out_s0[31] alu_inst|alu_out_s0[30] alu_inst|alu_out_s0[29] alu_inst|alu_out_s0[28] alu_inst|alu_out_s0[27] alu_inst|alu_out_s0[26] alu_inst|alu_out_s0[25] alu_inst|alu_out_s0[24] alu_inst|alu_out_s0[23] alu_inst|alu_out_s0[22] alu_inst|alu_out_s0[21] alu_inst|alu_out_s0[20] alu_inst|alu_out_s0[19] alu_inst|alu_out_s0[18] alu_inst|alu_out_s0[17] alu_inst|alu_out_s0[16] alu_inst|alu_out_s0[15] alu_inst|alu_out_s0[14] alu_inst|alu_out_s0[13] alu_inst|alu_out_s0[12] alu_inst|alu_out_s0[11] alu_inst|alu_out_s0[10] alu_inst|alu_out_s0[9] alu_inst|alu_out_s0[8] alu_inst|alu_out_s0[7] alu_inst|alu_out_s0[6] alu_inst|alu_out_s0[5] alu_inst|alu_out_s0[4] alu_inst|alu_out_s0[3] alu_inst|alu_out_s0[2] alu_inst|alu_out_s0[1] alu_inst|alu_out_s0[0] -autobundled
netbloc @alu_inst|alu_out_s0 1 2 1 3120 128n
load netBundle @alu_inst|alu_out_s0_i__0_n_ 32 alu_inst|alu_out_s0_i__0_n_0 alu_inst|alu_out_s0_i__0_n_1 alu_inst|alu_out_s0_i__0_n_2 alu_inst|alu_out_s0_i__0_n_3 alu_inst|alu_out_s0_i__0_n_4 alu_inst|alu_out_s0_i__0_n_5 alu_inst|alu_out_s0_i__0_n_6 alu_inst|alu_out_s0_i__0_n_7 alu_inst|alu_out_s0_i__0_n_8 alu_inst|alu_out_s0_i__0_n_9 alu_inst|alu_out_s0_i__0_n_10 alu_inst|alu_out_s0_i__0_n_11 alu_inst|alu_out_s0_i__0_n_12 alu_inst|alu_out_s0_i__0_n_13 alu_inst|alu_out_s0_i__0_n_14 alu_inst|alu_out_s0_i__0_n_15 alu_inst|alu_out_s0_i__0_n_16 alu_inst|alu_out_s0_i__0_n_17 alu_inst|alu_out_s0_i__0_n_18 alu_inst|alu_out_s0_i__0_n_19 alu_inst|alu_out_s0_i__0_n_20 alu_inst|alu_out_s0_i__0_n_21 alu_inst|alu_out_s0_i__0_n_22 alu_inst|alu_out_s0_i__0_n_23 alu_inst|alu_out_s0_i__0_n_24 alu_inst|alu_out_s0_i__0_n_25 alu_inst|alu_out_s0_i__0_n_26 alu_inst|alu_out_s0_i__0_n_27 alu_inst|alu_out_s0_i__0_n_28 alu_inst|alu_out_s0_i__0_n_29 alu_inst|alu_out_s0_i__0_n_30 alu_inst|alu_out_s0_i__0_n_31 -autobundled
netbloc @alu_inst|alu_out_s0_i__0_n_ 1 2 1 N 218
load netBundle @alu_inst|alu_out_s0_i__1_n_ 32 alu_inst|alu_out_s0_i__1_n_0 alu_inst|alu_out_s0_i__1_n_1 alu_inst|alu_out_s0_i__1_n_2 alu_inst|alu_out_s0_i__1_n_3 alu_inst|alu_out_s0_i__1_n_4 alu_inst|alu_out_s0_i__1_n_5 alu_inst|alu_out_s0_i__1_n_6 alu_inst|alu_out_s0_i__1_n_7 alu_inst|alu_out_s0_i__1_n_8 alu_inst|alu_out_s0_i__1_n_9 alu_inst|alu_out_s0_i__1_n_10 alu_inst|alu_out_s0_i__1_n_11 alu_inst|alu_out_s0_i__1_n_12 alu_inst|alu_out_s0_i__1_n_13 alu_inst|alu_out_s0_i__1_n_14 alu_inst|alu_out_s0_i__1_n_15 alu_inst|alu_out_s0_i__1_n_16 alu_inst|alu_out_s0_i__1_n_17 alu_inst|alu_out_s0_i__1_n_18 alu_inst|alu_out_s0_i__1_n_19 alu_inst|alu_out_s0_i__1_n_20 alu_inst|alu_out_s0_i__1_n_21 alu_inst|alu_out_s0_i__1_n_22 alu_inst|alu_out_s0_i__1_n_23 alu_inst|alu_out_s0_i__1_n_24 alu_inst|alu_out_s0_i__1_n_25 alu_inst|alu_out_s0_i__1_n_26 alu_inst|alu_out_s0_i__1_n_27 alu_inst|alu_out_s0_i__1_n_28 alu_inst|alu_out_s0_i__1_n_29 alu_inst|alu_out_s0_i__1_n_30 alu_inst|alu_out_s0_i__1_n_31 -autobundled
netbloc @alu_inst|alu_out_s0_i__1_n_ 1 2 1 3120 238n
load netBundle @alu_inst|alu_out_s0_i__2_n_ 32 alu_inst|alu_out_s0_i__2_n_0 alu_inst|alu_out_s0_i__2_n_1 alu_inst|alu_out_s0_i__2_n_2 alu_inst|alu_out_s0_i__2_n_3 alu_inst|alu_out_s0_i__2_n_4 alu_inst|alu_out_s0_i__2_n_5 alu_inst|alu_out_s0_i__2_n_6 alu_inst|alu_out_s0_i__2_n_7 alu_inst|alu_out_s0_i__2_n_8 alu_inst|alu_out_s0_i__2_n_9 alu_inst|alu_out_s0_i__2_n_10 alu_inst|alu_out_s0_i__2_n_11 alu_inst|alu_out_s0_i__2_n_12 alu_inst|alu_out_s0_i__2_n_13 alu_inst|alu_out_s0_i__2_n_14 alu_inst|alu_out_s0_i__2_n_15 alu_inst|alu_out_s0_i__2_n_16 alu_inst|alu_out_s0_i__2_n_17 alu_inst|alu_out_s0_i__2_n_18 alu_inst|alu_out_s0_i__2_n_19 alu_inst|alu_out_s0_i__2_n_20 alu_inst|alu_out_s0_i__2_n_21 alu_inst|alu_out_s0_i__2_n_22 alu_inst|alu_out_s0_i__2_n_23 alu_inst|alu_out_s0_i__2_n_24 alu_inst|alu_out_s0_i__2_n_25 alu_inst|alu_out_s0_i__2_n_26 alu_inst|alu_out_s0_i__2_n_27 alu_inst|alu_out_s0_i__2_n_28 alu_inst|alu_out_s0_i__2_n_29 alu_inst|alu_out_s0_i__2_n_30 alu_inst|alu_out_s0_i__2_n_31 -autobundled
netbloc @alu_inst|alu_out_s0_i__2_n_ 1 2 1 3160 258n
load netBundle @alu_inst|alu_out 32 alu_inst|alu_out[31] alu_inst|alu_out[30] alu_inst|alu_out[29] alu_inst|alu_out[28] alu_inst|alu_out[27] alu_inst|alu_out[26] alu_inst|alu_out[25] alu_inst|alu_out[24] alu_inst|alu_out[23] alu_inst|alu_out[22] alu_inst|alu_out[21] alu_inst|alu_out[20] alu_inst|alu_out[19] alu_inst|alu_out[18] alu_inst|alu_out[17] alu_inst|alu_out[16] alu_inst|alu_out[15] alu_inst|alu_out[14] alu_inst|alu_out[13] alu_inst|alu_out[12] alu_inst|alu_out[11] alu_inst|alu_out[10] alu_inst|alu_out[9] alu_inst|alu_out[8] alu_inst|alu_out[7] alu_inst|alu_out[6] alu_inst|alu_out[5] alu_inst|alu_out[4] alu_inst|alu_out[3] alu_inst|alu_out[2] alu_inst|alu_out[1] alu_inst|alu_out[0] -autobundled
netbloc @alu_inst|alu_out 1 3 2 3410 178 NJ
load netBundle @alu_inst|op2 32 alu_inst|op2[31] alu_inst|op2[30] alu_inst|op2[29] alu_inst|op2[28] alu_inst|op2[27] alu_inst|op2[26] alu_inst|op2[25] alu_inst|op2[24] alu_inst|op2[23] alu_inst|op2[22] alu_inst|op2[21] alu_inst|op2[20] alu_inst|op2[19] alu_inst|op2[18] alu_inst|op2[17] alu_inst|op2[16] alu_inst|op2[15] alu_inst|op2[14] alu_inst|op2[13] alu_inst|op2[12] alu_inst|op2[11] alu_inst|op2[10] alu_inst|op2[9] alu_inst|op2[8] alu_inst|op2[7] alu_inst|op2[6] alu_inst|op2[5] alu_inst|op2[4] alu_inst|op2[3] alu_inst|op2[2] alu_inst|op2[1] alu_inst|op2[0] -autobundled
netbloc @alu_inst|op2 1 1 1 2890 138n
load netBundle @immgen_inst|ins 25 immgen_inst|ins[31] immgen_inst|ins[30] immgen_inst|ins[29] immgen_inst|ins[28] immgen_inst|ins[27] immgen_inst|ins[26] immgen_inst|ins[25] immgen_inst|ins[24] immgen_inst|ins[23] immgen_inst|ins[22] immgen_inst|ins[21] immgen_inst|ins[20] immgen_inst|ins[19] immgen_inst|ins[18] immgen_inst|ins[17] immgen_inst|ins[16] immgen_inst|ins[15] immgen_inst|ins[14] immgen_inst|ins[13] immgen_inst|ins[12] immgen_inst|ins[11] immgen_inst|ins[10] immgen_inst|ins[9] immgen_inst|ins[8] immgen_inst|ins[7] -autobundled
netbloc @immgen_inst|ins 1 0 1 1530 516n
load netBundle @immgen_inst|ins_sel 2 immgen_inst|ins_sel[1] immgen_inst|ins_sel[0] -autobundled
netbloc @immgen_inst|ins_sel 1 0 1 N 626
load netBundle @immgen_inst|imm_gen 32 immgen_inst|imm_gen[31] immgen_inst|imm_gen[30] immgen_inst|imm_gen[29] immgen_inst|imm_gen[28] immgen_inst|imm_gen[27] immgen_inst|imm_gen[26] immgen_inst|imm_gen[25] immgen_inst|imm_gen[24] immgen_inst|imm_gen[23] immgen_inst|imm_gen[22] immgen_inst|imm_gen[21] immgen_inst|imm_gen[20] immgen_inst|imm_gen[19] immgen_inst|imm_gen[18] immgen_inst|imm_gen[17] immgen_inst|imm_gen[16] immgen_inst|imm_gen[15] immgen_inst|imm_gen[14] immgen_inst|imm_gen[13] immgen_inst|imm_gen[12] immgen_inst|imm_gen[11] immgen_inst|imm_gen[10] immgen_inst|imm_gen[9] immgen_inst|imm_gen[8] immgen_inst|imm_gen[7] immgen_inst|imm_gen[6] immgen_inst|imm_gen[5] immgen_inst|imm_gen[4] immgen_inst|imm_gen[3] immgen_inst|imm_gen[2] immgen_inst|imm_gen[1] immgen_inst|imm_gen[0] -autobundled
netbloc @immgen_inst|imm_gen 1 1 1 N 546
load netBundle @regfile_inst|rd 5 regfile_inst|rd[4] regfile_inst|rd[3] regfile_inst|rd[2] regfile_inst|rd[1] regfile_inst|rd[0] -autobundled
netbloc @regfile_inst|rd 1 0 3 1530 198 NJ 198 N
load netBundle @regfile_inst|rs1 5 regfile_inst|rs1[4] regfile_inst|rs1[3] regfile_inst|rs1[2] regfile_inst|rs1[1] regfile_inst|rs1[0] -autobundled
netbloc @regfile_inst|rs1 1 0 3 NJ 178 NJ 178 N
load netBundle @regfile_inst|rs2 5 regfile_inst|rs2[4] regfile_inst|rs2[3] regfile_inst|rs2[2] regfile_inst|rs2[1] regfile_inst|rs2[0] -autobundled
netbloc @regfile_inst|rs2 1 0 3 NJ 218 NJ 218 1880
load netBundle @regfile_inst|wr_data 32 regfile_inst|wr_data[31] regfile_inst|wr_data[30] regfile_inst|wr_data[29] regfile_inst|wr_data[28] regfile_inst|wr_data[27] regfile_inst|wr_data[26] regfile_inst|wr_data[25] regfile_inst|wr_data[24] regfile_inst|wr_data[23] regfile_inst|wr_data[22] regfile_inst|wr_data[21] regfile_inst|wr_data[20] regfile_inst|wr_data[19] regfile_inst|wr_data[18] regfile_inst|wr_data[17] regfile_inst|wr_data[16] regfile_inst|wr_data[15] regfile_inst|wr_data[14] regfile_inst|wr_data[13] regfile_inst|wr_data[12] regfile_inst|wr_data[11] regfile_inst|wr_data[10] regfile_inst|wr_data[9] regfile_inst|wr_data[8] regfile_inst|wr_data[7] regfile_inst|wr_data[6] regfile_inst|wr_data[5] regfile_inst|wr_data[4] regfile_inst|wr_data[3] regfile_inst|wr_data[2] regfile_inst|wr_data[1] regfile_inst|wr_data[0] -autobundled
netbloc @regfile_inst|wr_data 1 0 3 NJ 238 NJ 238 1900
load netBundle @regfile_inst|R_rs2 32 regfile_inst|R_rs2[31] regfile_inst|R_rs2[30] regfile_inst|R_rs2[29] regfile_inst|R_rs2[28] regfile_inst|R_rs2[27] regfile_inst|R_rs2[26] regfile_inst|R_rs2[25] regfile_inst|R_rs2[24] regfile_inst|R_rs2[23] regfile_inst|R_rs2[22] regfile_inst|R_rs2[21] regfile_inst|R_rs2[20] regfile_inst|R_rs2[19] regfile_inst|R_rs2[18] regfile_inst|R_rs2[17] regfile_inst|R_rs2[16] regfile_inst|R_rs2[15] regfile_inst|R_rs2[14] regfile_inst|R_rs2[13] regfile_inst|R_rs2[12] regfile_inst|R_rs2[11] regfile_inst|R_rs2[10] regfile_inst|R_rs2[9] regfile_inst|R_rs2[8] regfile_inst|R_rs2[7] regfile_inst|R_rs2[6] regfile_inst|R_rs2[5] regfile_inst|R_rs2[4] regfile_inst|R_rs2[3] regfile_inst|R_rs2[2] regfile_inst|R_rs2[1] regfile_inst|R_rs2[0] -autobundled
netbloc @regfile_inst|R_rs2 1 3 1 N 158
load netBundle @regfile_inst|R_rs1 32 regfile_inst|R_rs1[31] regfile_inst|R_rs1[30] regfile_inst|R_rs1[29] regfile_inst|R_rs1[28] regfile_inst|R_rs1[27] regfile_inst|R_rs1[26] regfile_inst|R_rs1[25] regfile_inst|R_rs1[24] regfile_inst|R_rs1[23] regfile_inst|R_rs1[22] regfile_inst|R_rs1[21] regfile_inst|R_rs1[20] regfile_inst|R_rs1[19] regfile_inst|R_rs1[18] regfile_inst|R_rs1[17] regfile_inst|R_rs1[16] regfile_inst|R_rs1[15] regfile_inst|R_rs1[14] regfile_inst|R_rs1[13] regfile_inst|R_rs1[12] regfile_inst|R_rs1[11] regfile_inst|R_rs1[10] regfile_inst|R_rs1[9] regfile_inst|R_rs1[8] regfile_inst|R_rs1[7] regfile_inst|R_rs1[6] regfile_inst|R_rs1[5] regfile_inst|R_rs1[4] regfile_inst|R_rs1[3] regfile_inst|R_rs1[2] regfile_inst|R_rs1[1] regfile_inst|R_rs1[0] -autobundled
netbloc @regfile_inst|R_rs1 1 3 1 2110 138n
load netBundle @fetch_inst|imm_gen 32 fetch_inst|imm_gen[31] fetch_inst|imm_gen[30] fetch_inst|imm_gen[29] fetch_inst|imm_gen[28] fetch_inst|imm_gen[27] fetch_inst|imm_gen[26] fetch_inst|imm_gen[25] fetch_inst|imm_gen[24] fetch_inst|imm_gen[23] fetch_inst|imm_gen[22] fetch_inst|imm_gen[21] fetch_inst|imm_gen[20] fetch_inst|imm_gen[19] fetch_inst|imm_gen[18] fetch_inst|imm_gen[17] fetch_inst|imm_gen[16] fetch_inst|imm_gen[15] fetch_inst|imm_gen[14] fetch_inst|imm_gen[13] fetch_inst|imm_gen[12] fetch_inst|imm_gen[11] fetch_inst|imm_gen[10] fetch_inst|imm_gen[9] fetch_inst|imm_gen[8] fetch_inst|imm_gen[7] fetch_inst|imm_gen[6] fetch_inst|imm_gen[5] fetch_inst|imm_gen[4] fetch_inst|imm_gen[3] fetch_inst|imm_gen[2] fetch_inst|imm_gen[1] fetch_inst|imm_gen[0] -autobundled
netbloc @fetch_inst|imm_gen 1 0 2 NJ 198 4200
load netBundle @fetch_inst|new_pc0 32 fetch_inst|new_pc0[31] fetch_inst|new_pc0[30] fetch_inst|new_pc0[29] fetch_inst|new_pc0[28] fetch_inst|new_pc0[27] fetch_inst|new_pc0[26] fetch_inst|new_pc0[25] fetch_inst|new_pc0[24] fetch_inst|new_pc0[23] fetch_inst|new_pc0[22] fetch_inst|new_pc0[21] fetch_inst|new_pc0[20] fetch_inst|new_pc0[19] fetch_inst|new_pc0[18] fetch_inst|new_pc0[17] fetch_inst|new_pc0[16] fetch_inst|new_pc0[15] fetch_inst|new_pc0[14] fetch_inst|new_pc0[13] fetch_inst|new_pc0[12] fetch_inst|new_pc0[11] fetch_inst|new_pc0[10] fetch_inst|new_pc0[9] fetch_inst|new_pc0[8] fetch_inst|new_pc0[7] fetch_inst|new_pc0[6] fetch_inst|new_pc0[5] fetch_inst|new_pc0[4] fetch_inst|new_pc0[3] fetch_inst|new_pc0[2] fetch_inst|new_pc0[1] fetch_inst|new_pc0[0] -autobundled
netbloc @fetch_inst|new_pc0 1 2 1 4440 128n
load netBundle @fetch_inst|new_pc 32 fetch_inst|new_pc[31] fetch_inst|new_pc[30] fetch_inst|new_pc[29] fetch_inst|new_pc[28] fetch_inst|new_pc[27] fetch_inst|new_pc[26] fetch_inst|new_pc[25] fetch_inst|new_pc[24] fetch_inst|new_pc[23] fetch_inst|new_pc[22] fetch_inst|new_pc[21] fetch_inst|new_pc[20] fetch_inst|new_pc[19] fetch_inst|new_pc[18] fetch_inst|new_pc[17] fetch_inst|new_pc[16] fetch_inst|new_pc[15] fetch_inst|new_pc[14] fetch_inst|new_pc[13] fetch_inst|new_pc[12] fetch_inst|new_pc[11] fetch_inst|new_pc[10] fetch_inst|new_pc[9] fetch_inst|new_pc[8] fetch_inst|new_pc[7] fetch_inst|new_pc[6] fetch_inst|new_pc[5] fetch_inst|new_pc[4] fetch_inst|new_pc[3] fetch_inst|new_pc[2] fetch_inst|new_pc[1] fetch_inst|new_pc[0] -autobundled
netbloc @fetch_inst|new_pc 1 3 1 4730 198n
load netBundle @fetch_inst|pc_plus4 32 fetch_inst|pc_plus4[31] fetch_inst|pc_plus4[30] fetch_inst|pc_plus4[29] fetch_inst|pc_plus4[28] fetch_inst|pc_plus4[27] fetch_inst|pc_plus4[26] fetch_inst|pc_plus4[25] fetch_inst|pc_plus4[24] fetch_inst|pc_plus4[23] fetch_inst|pc_plus4[22] fetch_inst|pc_plus4[21] fetch_inst|pc_plus4[20] fetch_inst|pc_plus4[19] fetch_inst|pc_plus4[18] fetch_inst|pc_plus4[17] fetch_inst|pc_plus4[16] fetch_inst|pc_plus4[15] fetch_inst|pc_plus4[14] fetch_inst|pc_plus4[13] fetch_inst|pc_plus4[12] fetch_inst|pc_plus4[11] fetch_inst|pc_plus4[10] fetch_inst|pc_plus4[9] fetch_inst|pc_plus4[8] fetch_inst|pc_plus4[7] fetch_inst|pc_plus4[6] fetch_inst|pc_plus4[5] fetch_inst|pc_plus4[4] fetch_inst|pc_plus4[3] fetch_inst|pc_plus4[2] fetch_inst|pc_plus4[1] fetch_inst|pc_plus4[0] -autobundled
netbloc @fetch_inst|pc_plus4 1 2 3 4440 398 NJ 398 5040
load netBundle @fetch_inst|curr_pc 32 fetch_inst|curr_pc[31] fetch_inst|curr_pc[30] fetch_inst|curr_pc[29] fetch_inst|curr_pc[28] fetch_inst|curr_pc[27] fetch_inst|curr_pc[26] fetch_inst|curr_pc[25] fetch_inst|curr_pc[24] fetch_inst|curr_pc[23] fetch_inst|curr_pc[22] fetch_inst|curr_pc[21] fetch_inst|curr_pc[20] fetch_inst|curr_pc[19] fetch_inst|curr_pc[18] fetch_inst|curr_pc[17] fetch_inst|curr_pc[16] fetch_inst|curr_pc[15] fetch_inst|curr_pc[14] fetch_inst|curr_pc[13] fetch_inst|curr_pc[12] fetch_inst|curr_pc[11] fetch_inst|curr_pc[10] fetch_inst|curr_pc[9] fetch_inst|curr_pc[8] fetch_inst|curr_pc[7] fetch_inst|curr_pc[6] fetch_inst|curr_pc[5] fetch_inst|curr_pc[4] fetch_inst|curr_pc[3] fetch_inst|curr_pc[2] fetch_inst|curr_pc[1] fetch_inst|curr_pc[0] -autobundled
netbloc @fetch_inst|curr_pc 1 1 4 4220 318 NJ 318 4710 258 5040
load netBundle @data_mem_inst|R_rs2 32 data_mem_inst|R_rs2[31] data_mem_inst|R_rs2[30] data_mem_inst|R_rs2[29] data_mem_inst|R_rs2[28] data_mem_inst|R_rs2[27] data_mem_inst|R_rs2[26] data_mem_inst|R_rs2[25] data_mem_inst|R_rs2[24] data_mem_inst|R_rs2[23] data_mem_inst|R_rs2[22] data_mem_inst|R_rs2[21] data_mem_inst|R_rs2[20] data_mem_inst|R_rs2[19] data_mem_inst|R_rs2[18] data_mem_inst|R_rs2[17] data_mem_inst|R_rs2[16] data_mem_inst|R_rs2[15] data_mem_inst|R_rs2[14] data_mem_inst|R_rs2[13] data_mem_inst|R_rs2[12] data_mem_inst|R_rs2[11] data_mem_inst|R_rs2[10] data_mem_inst|R_rs2[9] data_mem_inst|R_rs2[8] data_mem_inst|R_rs2[7] data_mem_inst|R_rs2[6] data_mem_inst|R_rs2[5] data_mem_inst|R_rs2[4] data_mem_inst|R_rs2[3] data_mem_inst|R_rs2[2] data_mem_inst|R_rs2[1] data_mem_inst|R_rs2[0] -autobundled
netbloc @data_mem_inst|R_rs2 1 0 1 210 98n
load netBundle @data_mem_inst|alu_out 8 data_mem_inst|alu_out[9] data_mem_inst|alu_out[8] data_mem_inst|alu_out[7] data_mem_inst|alu_out[6] data_mem_inst|alu_out[5] data_mem_inst|alu_out[4] data_mem_inst|alu_out[3] data_mem_inst|alu_out[2] -autobundled
netbloc @data_mem_inst|alu_out 1 0 1 190 118n
load netBundle @data_mem_inst|wr_data_mem 32 data_mem_inst|wr_data_mem[31] data_mem_inst|wr_data_mem[30] data_mem_inst|wr_data_mem[29] data_mem_inst|wr_data_mem[28] data_mem_inst|wr_data_mem[27] data_mem_inst|wr_data_mem[26] data_mem_inst|wr_data_mem[25] data_mem_inst|wr_data_mem[24] data_mem_inst|wr_data_mem[23] data_mem_inst|wr_data_mem[22] data_mem_inst|wr_data_mem[21] data_mem_inst|wr_data_mem[20] data_mem_inst|wr_data_mem[19] data_mem_inst|wr_data_mem[18] data_mem_inst|wr_data_mem[17] data_mem_inst|wr_data_mem[16] data_mem_inst|wr_data_mem[15] data_mem_inst|wr_data_mem[14] data_mem_inst|wr_data_mem[13] data_mem_inst|wr_data_mem[12] data_mem_inst|wr_data_mem[11] data_mem_inst|wr_data_mem[10] data_mem_inst|wr_data_mem[9] data_mem_inst|wr_data_mem[8] data_mem_inst|wr_data_mem[7] data_mem_inst|wr_data_mem[6] data_mem_inst|wr_data_mem[5] data_mem_inst|wr_data_mem[4] data_mem_inst|wr_data_mem[3] data_mem_inst|wr_data_mem[2] data_mem_inst|wr_data_mem[1] data_mem_inst|wr_data_mem[0] -autobundled
netbloc @data_mem_inst|wr_data_mem 1 1 1 N 178
load netBundle @alu_op 2 alu_op[1] alu_op[0] -autobundled
netbloc @alu_op 1 3 6 2410 598 3670J 578 5280J 428 5780J 758 6740J 508 7940
load netBundle @alu_out 32 alu_out[31] alu_out[30] alu_out[29] alu_out[28] alu_out[27] alu_out[26] alu_out[25] alu_out[24] alu_out[23] alu_out[22] alu_out[21] alu_out[20] alu_out[19] alu_out[18] alu_out[17] alu_out[16] alu_out[15] alu_out[14] alu_out[13] alu_out[12] alu_out[11] alu_out[10] alu_out[9] alu_out[8] alu_out[7] alu_out[6] alu_out[5] alu_out[4] alu_out[3] alu_out[2] alu_out[1] alu_out[0] -autobundled
netbloc @alu_out 1 0 5 20 50 590 278 1290J 298 2290J 50 3670
load netBundle @wr_data_mem 32 wr_data_mem[31] wr_data_mem[30] wr_data_mem[29] wr_data_mem[28] wr_data_mem[27] wr_data_mem[26] wr_data_mem[25] wr_data_mem[24] wr_data_mem[23] wr_data_mem[22] wr_data_mem[21] wr_data_mem[20] wr_data_mem[19] wr_data_mem[18] wr_data_mem[17] wr_data_mem[16] wr_data_mem[15] wr_data_mem[14] wr_data_mem[13] wr_data_mem[12] wr_data_mem[11] wr_data_mem[10] wr_data_mem[9] wr_data_mem[8] wr_data_mem[7] wr_data_mem[6] wr_data_mem[5] wr_data_mem[4] wr_data_mem[3] wr_data_mem[2] wr_data_mem[1] wr_data_mem[0] -autobundled
netbloc @wr_data_mem 1 1 1 570 168n
load netBundle @curr_pc 8 curr_pc[9] curr_pc[8] curr_pc[7] curr_pc[6] curr_pc[5] curr_pc[4] curr_pc[3] curr_pc[2] -autobundled
netbloc @curr_pc 1 5 1 5180 168n
load netBundle @pc_plus4 32 pc_plus4[31] pc_plus4[30] pc_plus4[29] pc_plus4[28] pc_plus4[27] pc_plus4[26] pc_plus4[25] pc_plus4[24] pc_plus4[23] pc_plus4[22] pc_plus4[21] pc_plus4[20] pc_plus4[19] pc_plus4[18] pc_plus4[17] pc_plus4[16] pc_plus4[15] pc_plus4[14] pc_plus4[13] pc_plus4[12] pc_plus4[11] pc_plus4[10] pc_plus4[9] pc_plus4[8] pc_plus4[7] pc_plus4[6] pc_plus4[5] pc_plus4[4] pc_plus4[3] pc_plus4[2] pc_plus4[1] pc_plus4[0] -autobundled
netbloc @pc_plus4 1 1 5 630 318 1250J 358 2330J 498 3730J 458 5180
load netBundle @imm_gen 32 imm_gen[31] imm_gen[30] imm_gen[29] imm_gen[28] imm_gen[27] imm_gen[26] imm_gen[25] imm_gen[24] imm_gen[23] imm_gen[22] imm_gen[21] imm_gen[20] imm_gen[19] imm_gen[18] imm_gen[17] imm_gen[16] imm_gen[15] imm_gen[14] imm_gen[13] imm_gen[12] imm_gen[11] imm_gen[10] imm_gen[9] imm_gen[8] imm_gen[7] imm_gen[6] imm_gen[5] imm_gen[4] imm_gen[3] imm_gen[2] imm_gen[1] imm_gen[0] -autobundled
netbloc @imm_gen 1 3 2 2270 30 3710
load netBundle @ins 32 ins[31] ins[30] ins[29] ins[28] ins[27] ins[26] ins[25] ins[24] ins[23] ins[22] ins[21] ins[20] ins[19] ins[18] ins[17] ins[16] ins[15] ins[14] ins[13] ins[12] ins[11] ins[10] ins[9] ins[8] ins[7] ins[6] ins[5] ins[4] ins[3] ins[2] ins[1] ins[0] -autobundled
netbloc @ins 1 2 6 1350 706 2230J 718 3790J 698 5340J 548 5840 738 6720J
load netBundle @alu_oper_sel 2 alu_oper_sel[1] alu_oper_sel[0] -autobundled
netbloc @alu_oper_sel 1 7 1 6740 178n
load netBundle @ins_sel 2 ins_sel[1] ins_sel[0] -autobundled
netbloc @ins_sel 1 2 6 1390 438 2230J 618 3790J 598 5300J 448 5760J 778 6700
load netBundle @wr_data_sel 2 wr_data_sel[1] wr_data_sel[0] -autobundled
netbloc @wr_data_sel 1 1 7 610 358 1230J 398 2310J 538 3770J 518 5240J 368 5820J 698 6620
load netBundle @R_rs1 32 R_rs1[31] R_rs1[30] R_rs1[29] R_rs1[28] R_rs1[27] R_rs1[26] R_rs1[25] R_rs1[24] R_rs1[23] R_rs1[22] R_rs1[21] R_rs1[20] R_rs1[19] R_rs1[18] R_rs1[17] R_rs1[16] R_rs1[15] R_rs1[14] R_rs1[13] R_rs1[12] R_rs1[11] R_rs1[10] R_rs1[9] R_rs1[8] R_rs1[7] R_rs1[6] R_rs1[5] R_rs1[4] R_rs1[3] R_rs1[2] R_rs1[1] R_rs1[0] -autobundled
netbloc @R_rs1 1 3 1 2350 118n
load netBundle @R_rs2 32 R_rs2[31] R_rs2[30] R_rs2[29] R_rs2[28] R_rs2[27] R_rs2[26] R_rs2[25] R_rs2[24] R_rs2[23] R_rs2[22] R_rs2[21] R_rs2[20] R_rs2[19] R_rs2[18] R_rs2[17] R_rs2[16] R_rs2[15] R_rs2[14] R_rs2[13] R_rs2[12] R_rs2[11] R_rs2[10] R_rs2[9] R_rs2[8] R_rs2[7] R_rs2[6] R_rs2[5] R_rs2[4] R_rs2[3] R_rs2[2] R_rs2[1] R_rs2[0] -autobundled
netbloc @R_rs2 1 0 4 60 10 NJ 10 NJ 10 2370
load netBundle @wr_data 32 wr_data[31] wr_data[30] wr_data[29] wr_data[28] wr_data[27] wr_data[26] wr_data[25] wr_data[24] wr_data[23] wr_data[22] wr_data[21] wr_data[20] wr_data[19] wr_data[18] wr_data[17] wr_data[16] wr_data[15] wr_data[14] wr_data[13] wr_data[12] wr_data[11] wr_data[10] wr_data[9] wr_data[8] wr_data[7] wr_data[6] wr_data[5] wr_data[4] wr_data[3] wr_data[2] wr_data[1] wr_data[0] -autobundled
netbloc @wr_data 1 2 1 1330 148n
levelinfo -pg 1 0 160 770 1500 2570 4010 5470 5980 6860 7960
levelinfo -hier alu_control_inst * 6940 7150 7360 7710 *
levelinfo -hier alu_inst * 2750 2970 3290 3440 *
levelinfo -hier data_mem_inst * 240 *
levelinfo -hier fetch_inst * 4090 4300 4570 4850 *
levelinfo -hier immgen_inst * 1680 *
levelinfo -hier instr_mem_inst * 5510 *
levelinfo -hier main_control_inst * 6080 6280 *
levelinfo -hier regfile_inst * 1620 1780 1930 *
levelinfo -hier wr_back_inst * 950 *
pagesize -pg 1 -db -bbox -sgen -70 0 7960 870
pagesize -hier alu_control_inst -db -bbox -sgen 6860 278 7840 478
pagesize -hier alu_inst -db -bbox -sgen 2570 78 3560 428
pagesize -hier data_mem_inst -db -bbox -sgen 160 78 430 268
pagesize -hier fetch_inst -db -bbox -sgen 4010 78 5070 428
pagesize -hier immgen_inst -db -bbox -sgen 1500 466 1810 656
pagesize -hier instr_mem_inst -db -bbox -sgen 5470 118 5660 218
pagesize -hier main_control_inst -db -bbox -sgen 5980 58 6480 628
pagesize -hier regfile_inst -db -bbox -sgen 1500 38 2140 268
pagesize -hier wr_back_inst -db -bbox -sgen 770 78 1080 228
show
fullfit
#
# initialize ictrl to current module risc_cpu work:risc_cpu:NOFILE
ictrl init topinfo |
