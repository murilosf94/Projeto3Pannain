LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.FullPackage.all;

ENTITY RegMEMWB IS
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
END RegMEMWB;

ARCHITECTURE Behavior OF RegMEMWB IS
BEGIN
	
	PROCESS (reset, clock)
   BEGIN
		IF reset = '1' THEN
		
			WB_read_data		<= (OTHERS => '0');
			WB_ALU_result		<= (OTHERS => '0');
			WB_RegDst_Result	<= (OTHERS => '0');
			
			WB_RegWrite			<= '0';
			WB_MemToReg			<= '0';			
			
		ELSIF rising_edge(clock) THEN
		
			IF enable = '1' THEN -- Libera a entrada de dados
				
				WB_read_data		<= MEM_read_data;
				WB_ALU_result		<= MEM_ALU_result;
				WB_RegDst_Result	<= MEM_RegDst_Result;
				
				WB_RegWrite			<= MEM_RegWrite;
				WB_MemToReg			<= MEM_MemToReg;
				
			END IF;
		END IF;
   END PROCESS;
END Behavior;