transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -2008 -work work {C:/Users/Usuario/Desktop/FACULDADE/6_Semestre/Arquitetura_de_Computadores/PROJETO3/FullPackage.vhd}
vcom -2008 -work work {C:/Users/Usuario/Desktop/FACULDADE/6_Semestre/Arquitetura_de_Computadores/PROJETO3/ClockDivider.vhd}
vcom -2008 -work work {C:/Users/Usuario/Desktop/FACULDADE/6_Semestre/Arquitetura_de_Computadores/PROJETO3/SevenSegDecoder.vhd}
vcom -2008 -work work {C:/Users/Usuario/Desktop/FACULDADE/6_Semestre/Arquitetura_de_Computadores/PROJETO3/FPGA_Interface.vhd}
vcom -2008 -work work {C:/Users/Usuario/Desktop/FACULDADE/6_Semestre/Arquitetura_de_Computadores/PROJETO3/ALU.vhd}
vcom -2008 -work work {C:/Users/Usuario/Desktop/FACULDADE/6_Semestre/Arquitetura_de_Computadores/PROJETO3/ALUControl.vhd}
vcom -2008 -work work {C:/Users/Usuario/Desktop/FACULDADE/6_Semestre/Arquitetura_de_Computadores/PROJETO3/RegIFID.vhd}
vcom -2008 -work work {C:/Users/Usuario/Desktop/FACULDADE/6_Semestre/Arquitetura_de_Computadores/PROJETO3/RegIDEX.vhd}
vcom -2008 -work work {C:/Users/Usuario/Desktop/FACULDADE/6_Semestre/Arquitetura_de_Computadores/PROJETO3/RegEXMEM.vhd}
vcom -2008 -work work {C:/Users/Usuario/Desktop/FACULDADE/6_Semestre/Arquitetura_de_Computadores/PROJETO3/RegMEMWB.vhd}
vcom -2008 -work work {C:/Users/Usuario/Desktop/FACULDADE/6_Semestre/Arquitetura_de_Computadores/PROJETO3/ControlUnity.vhd}
vcom -2008 -work work {C:/Users/Usuario/Desktop/FACULDADE/6_Semestre/Arquitetura_de_Computadores/PROJETO3/Registers.vhd}
vcom -2008 -work work {C:/Users/Usuario/Desktop/FACULDADE/6_Semestre/Arquitetura_de_Computadores/PROJETO3/InstructionMemory.vhd}
vcom -2008 -work work {C:/Users/Usuario/Desktop/FACULDADE/6_Semestre/Arquitetura_de_Computadores/PROJETO3/PC.vhd}
vcom -2008 -work work {C:/Users/Usuario/Desktop/FACULDADE/6_Semestre/Arquitetura_de_Computadores/PROJETO3/DataMemory.vhd}
vcom -2008 -work work {C:/Users/Usuario/Desktop/FACULDADE/6_Semestre/Arquitetura_de_Computadores/PROJETO3/ForwardUnity.vhd}
vcom -2008 -work work {C:/Users/Usuario/Desktop/FACULDADE/6_Semestre/Arquitetura_de_Computadores/PROJETO3/MUX2_1.vhd}
vcom -2008 -work work {C:/Users/Usuario/Desktop/FACULDADE/6_Semestre/Arquitetura_de_Computadores/PROJETO3/MUX4_1.vhd}
vcom -2008 -work work {C:/Users/Usuario/Desktop/FACULDADE/6_Semestre/Arquitetura_de_Computadores/PROJETO3/HazardDetectionUnit.vhd}
vcom -2008 -work work {C:/Users/Usuario/Desktop/FACULDADE/6_Semestre/Arquitetura_de_Computadores/PROJETO3/PipelineProcessor.vhd}
vcom -2008 -work work {C:/Users/Usuario/Desktop/FACULDADE/6_Semestre/Arquitetura_de_Computadores/PROJETO3/MUX2_1_4_regs.vhd}

