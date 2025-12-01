LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.FullPackage.all;

ENTITY RegEXMEM IS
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
END RegEXMEM;

ARCHITECTURE Behavior OF RegEXMEM IS
BEGIN
	
	PROCESS (reset, clock)
   BEGIN
		IF reset = '1' THEN
			
			MEM_Branch_Result	<= (OTHERS => '0');
			MEM_Zero 			<= '0';
			MEM_ALU_result		<= (OTHERS => '0');
			MEM_read_data_2	<= (OTHERS => '0');
			MEM_RegDst_Result	<= (OTHERS => '0');
			
			MEM_RegWrite		<= '0';
			MEM_MemToReg		<= '0';
			
			MEM_Branch			<= '0';
			MEM_MemRead			<= '0';
			MEM_MemWrite		<= '0';			
			
		ELSIF rising_edge(clock) THEN
		
			IF enable = '1' THEN -- Libera a entrada de dados
				
				MEM_Branch_Result	<= EX_Branch_Result;
				MEM_Zero				<= EX_Zero;
				MEM_ALU_result		<= EX_ALU_result;
				MEM_read_data_2	<= EX_read_data_2;
				MEM_RegDst_Result	<= EX_RegDst_Result;
				
				MEM_RegWrite		<= EX_RegWrite;
				MEM_MemToReg		<= EX_MemToReg;				
				
				MEM_Branch			<= EX_Branch;
				MEM_MemRead			<= EX_MemRead;
				MEM_MemWrite		<= EX_MemWrite;
				
			END IF;
		END IF;
   END PROCESS;
END Behavior;