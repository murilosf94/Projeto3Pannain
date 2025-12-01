LIBRARY ieee;
USE ieee.std_logic_1164.all;

PACKAGE FullPackage IS

	COMPONENT MUX2_1 IS
	PORT (
		s			: IN STD_LOGIC;
		Input_1	: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
		Input_2	: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
		
		Output	: OUT STD_LOGIC_VECTOR (15 DOWNTO 0)
	);
	END COMPONENT;
	
	COMPONENT MUX4_1 IS
	PORT (
		s			: IN STD_LOGIC_VECTOR (1 DOWNTO 0);
		Input_0	: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
		Input_1	: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
		Input_2	: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
		Input_3	: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
		
		Output	: OUT STD_LOGIC_VECTOR (15 DOWNTO 0)
	);
	END COMPONENT;

-- ============================================================ --
-- ======================== ESTÁGIO IF ======================== --
-- ============================================================ --
	COMPONENT PC IS
	PORT (
		clock, reset	: IN STD_LOGIC;
		stall				: IN STD_LOGIC;
		Address_in		: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
		Address_out		: OUT STD_LOGIC_VECTOR (15 DOWNTO 0)
	);
	END COMPONENT;
	
	COMPONENT InstructionMemory IS
	PORT (
		Address		: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
		Instruction : OUT STD_LOGIC_VECTOR (15 DOWNTO 0)
	);
	END COMPONENT;
	
	COMPONENT RegIFID IS
	PORT (
		clock, reset, enable	: IN STD_LOGIC;
		instruction				: IN	STD_LOGIC_VECTOR (15 DOWNTO 0);
		pc_add_1					: IN	STD_LOGIC_VECTOR (15 DOWNTO 0);
		ID_instruction			: OUT	STD_LOGIC_VECTOR (15 DOWNTO 0);
		ID_pc_add_1				: OUT	STD_LOGIC_VECTOR (15 DOWNTO 0)
	);
	END COMPONENT;
	

-- ============================================================ --
-- ======================== ESTÁGIO ID ======================== --
-- ============================================================ --

	COMPONENT ControlUnity IS
	PORT (
		instruction	: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	
	-- Armazenamento dos sinais de controle
		-- WB	
		RegWrite		: OUT STD_LOGIC;
		MemToReg		: OUT STD_LOGIC;
		
		-- MEM
		Branch		: OUT STD_LOGIC;
		MemRead		: OUT STD_LOGIC;
		MemWrite		: OUT STD_LOGIC;
		
		-- EX
		RegDst		: OUT STD_LOGIC;
		AluOp			: OUT STD_LOGIC_VECTOR (1 DOWNTO 0);
		ALUSrc		: OUT STD_LOGIC;
		
		-- Jump
		Jump			: OUT STD_LOGIC
	);
	END COMPONENT;
	
	COMPONENT Registers IS
	PORT (
	clock			: IN STD_LOGIC;
	read_reg_1	: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
	read_reg_2	: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
	write_reg	: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
	write_data	: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	
	read_data_1	: OUT STD_LOGIC_VECTOR (15 DOWNTO 0);
	read_data_2	: OUT STD_LOGIC_VECTOR (15 DOWNTO 0);
	
	
	debug_addr : IN  STD_LOGIC_VECTOR(3 DOWNTO 0); -- Vem dos Switches
   debug_data : OUT STD_LOGIC_VECTOR(15 DOWNTO 0); -- Vai para os HEX
	 
	 
	RegWrite		: IN STD_LOGIC
	);
	END COMPONENT;
	
	COMPONENT RegIDEX IS
	PORT (
	clock, reset, enable	: IN STD_LOGIC;
-- Entradas do registrador de pipeline
	ID_pc_add_1				: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	ID_read_data_1			: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	ID_read_data_2			: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	ID_extension			: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	ID_inst12_9				: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
	ID_inst8_5				: IN STD_LOGIC_VECTOR (3 DOWNTO 0); -- rt
	ID_inst4_1				: IN STD_LOGIC_VECTOR (3 DOWNTO 0); -- rd
	
-- Armazenamento dos sinais de controle
	-- WB	
	ID_RegWrite				: IN STD_LOGIC;
	ID_MemToReg				: IN STD_LOGIC;
	
	-- MEM
	ID_Branch				: IN STD_LOGIC;
	ID_MemRead				: IN STD_LOGIC;
	ID_MemWrite				: IN STD_LOGIC;
	
	-- EX
	ID_RegDst				: IN STD_LOGIC;
	ID_AluOp					: IN STD_LOGIC_VECTOR (1 DOWNTO 0);
	ID_ALUSrc				: IN STD_LOGIC;
	
	ID_Jump					: IN STD_LOGIC;
	
	-- WB	
	EX_RegWrite				: OUT STD_LOGIC;
	EX_MemToReg				: OUT STD_LOGIC;
	
	-- MEM
	EX_Branch				: OUT STD_LOGIC;
	EX_MemRead				: OUT STD_LOGIC;
	EX_MemWrite				: OUT STD_LOGIC;
	
	-- EX
	EX_RegDst				: OUT STD_LOGIC;
	EX_AluOp					: OUT STD_LOGIC_VECTOR (1 DOWNTO 0);
	EX_ALUSrc				: OUT STD_LOGIC;
	
	EX_Jump					: OUT STD_LOGIC;
	
-- Saídas do registrador de pipeline
	EX_pc_add_1				: OUT STD_LOGIC_VECTOR (15 DOWNTO 0);
	EX_read_data_1			: OUT STD_LOGIC_VECTOR (15 DOWNTO 0);
	EX_read_data_2			: OUT STD_LOGIC_VECTOR (15 DOWNTO 0);
	EX_extension			: OUT STD_LOGIC_VECTOR (15 DOWNTO 0);
	EX_inst12_9				: OUT STD_LOGIC_VECTOR (3 DOWNTO 0);
	EX_inst8_5				: OUT STD_LOGIC_VECTOR (3 DOWNTO 0);
	EX_inst4_1				: OUT STD_LOGIC_VECTOR (3 DOWNTO 0)
	);
	END COMPONENT;
	
	
-- ============================================================ --
-- ======================== ESTÁGIO EX ======================== --
-- ============================================================ --
	COMPONENT MUX2_1_4_regs IS
	PORT (
		s			: IN STD_LOGIC;
		Input_1	: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
		Input_2	: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
		
		Output	: OUT STD_LOGIC_VECTOR (3 DOWNTO 0)
	);
	END COMPONENT;

	COMPONENT ALUControl IS
	PORT (
		ALUOp				: IN STD_LOGIC_VECTOR (1 DOWNTO 0);
		funct				: IN STD_LOGIC;
		ALUControlOUT	: OUT STD_LOGIC_VECTOR (3 DOWNTO 0)
	);
	END COMPONENT;
	
	COMPONENT ALU IS
	PORT (
		A				: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
		B				: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
		ALUControl	: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
		Result		: OUT STD_LOGIC_VECTOR (15 DOWNTO 0);
		Zero			: OUT STD_LOGIC
	);
	END COMPONENT;
	
	COMPONENT ForwardUnity IS
	PORT (
		IDEX_rs			: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
		IDEX_rt			: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
		
		EXMEM_rd			: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
		MEMWB_rd			: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
		
		EXMEM_RegWrite	: IN STD_LOGIC;
		MEMWB_RegWrite	: IN STD_LOGIC;
		
		ForwardA			: OUT STD_LOGIC_VECTOR (1 DOWNTO 0);
		ForwardB			: OUT STD_LOGIC_VECTOR (1 DOWNTO 0)
	);
	END COMPONENT;
	
	COMPONENT RegEXMEM IS
	PORT (
		clock, reset, enable	: IN STD_LOGIC;
		
		-- Entradas do registrador de pipeline
		EX_Branch_Result		: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
		EX_Zero					: IN STD_LOGIC;
		EX_ALU_result			: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
		EX_read_data_2			: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
		EX_RegDst_Result		: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
		
	-- Armazenamento dos sinais de controle
		-- WB	
		EX_RegWrite				: IN STD_LOGIC;
		EX_MemToReg				: IN STD_LOGIC;
		
		-- MEM
		EX_Branch				: IN STD_LOGIC;
		EX_MemRead				: IN STD_LOGIC;
		EX_MemWrite				: IN STD_LOGIC;
		
		
		-- WB	
		MEM_RegWrite			: OUT STD_LOGIC;
		MEM_MemToReg			: OUT STD_LOGIC;
		
		-- MEM
		MEM_Branch				: OUT STD_LOGIC;
		MEM_MemRead				: OUT STD_LOGIC;
		MEM_MemWrite			: OUT STD_LOGIC;
		
		
	-- Saídas do registrador de pipeline
		MEM_Branch_Result		: OUT STD_LOGIC_VECTOR (15 DOWNTO 0);
		MEM_Zero					: OUT STD_LOGIC;
		MEM_ALU_result			: OUT STD_LOGIC_VECTOR (15 DOWNTO 0);
		MEM_read_data_2		: OUT STD_LOGIC_VECTOR (15 DOWNTO 0);
		MEM_RegDst_Result		: OUT STD_LOGIC_VECTOR (3 DOWNTO 0)
	
	);
	END COMPONENT;
-- ============================================================ --
-- ======================== ESTÁGIO MEM ======================== --
-- ============================================================ --	

COMPONENT DataMemory IS
PORT (
	clock			: IN STD_LOGIC;
	MemWrite		: IN STD_LOGIC;
	MemRead		: IN STD_LOGIC;
	Address		: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	Write_data	: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	
	Read_data	: OUT STD_LOGIC_VECTOR (15 DOWNTO 0)
);
END COMPONENT;


COMPONENT RegMEMWB IS
PORT (
	clock, reset, enable	: IN STD_LOGIC;
-- Entradas do registrador de pipeline
	MEM_read_data			: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	MEM_ALU_result			: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	MEM_RegDst_Result		: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
	
-- Armazenamento dos sinais de controle
	-- WB	
	MEM_RegWrite			: IN STD_LOGIC;
	MEM_MemToReg			: IN STD_LOGIC;
	
	-- WB	
	WB_RegWrite				: OUT STD_LOGIC;
	WB_MemToReg				: OUT STD_LOGIC;
	
	
-- Saídas do registrador de pipeline
	WB_read_data			: OUT STD_LOGIC_VECTOR (15 DOWNTO 0);
	WB_ALU_result			: OUT STD_LOGIC_VECTOR (15 DOWNTO 0);
	WB_RegDst_Result		: OUT STD_LOGIC_VECTOR (3 DOWNTO 0)
);
END COMPONENT;

COMPONENT HazardDetectionUnit IS
PORT (
	-- Sinais do estágio EX
	IDEX_MemRead	: IN STD_LOGIC;
	IDEX_rt			: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
	
	-- Sinais do estágio ID
	IFID_rs			: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
	IFID_rt			: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
	
	-- Controle de Stall
	PC_Write			: OUT STD_LOGIC; -- Normal = 1 | Trava PC = 0
	IFID_Write		: OUT STD_LOGIC; -- Normal = 1 | Trava IF/ID = 0
	Stall				: OUT STD_LOGIC  -- Normal = 0 | Ativa bolha = 1
);
END COMPONENT;
	
END PACKAGE;	