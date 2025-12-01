LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.FullPackage.all;

ENTITY RegIDEX IS
PORT (
	clock, reset, enable	: IN STD_LOGIC;
-- Entradas do registrador de pipeline
	ID_pc_add_1				: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	ID_read_data_1			: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	ID_read_data_2			: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	ID_extension			: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	ID_inst12_9				: IN STD_LOGIC_VECTOR (3 DOWNTO 0); -- rs ( para forwardUnity )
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
END RegIDEX;

ARCHITECTURE Behavior OF RegIDEX IS
BEGIN
	
	PROCESS (reset, clock)
   BEGIN
		IF reset = '1' THEN
			
			EX_pc_add_1		<= (OTHERS => '0');
			EX_read_data_1 <= (OTHERS => '0');
			EX_read_data_2	<= (OTHERS => '0');
			EX_extension	<= (OTHERS => '0');
			EX_inst12_9		<= (OTHERS => '0');
			EX_inst8_5		<= (OTHERS => '0');
			EX_inst4_1		<= (OTHERS => '0');
			
			EX_RegWrite		<= '0';
			EX_MemToReg		<= '0';
			
			EX_Branch		<= '0';
			EX_MemRead		<= '0';
			EX_MemWrite		<= '0';
			
			EX_RegDst		<= '0';
			EX_AluOp			<= "00";
			EX_AluSrc		<= '0';
			
			EX_Jump			<= '0';
			
			
		ELSIF rising_edge(clock) THEN
		
			IF enable = '1' THEN -- Libera a entrada de dados
				
				EX_pc_add_1		<= ID_pc_add_1;
				EX_read_data_1	<= ID_read_data_1;
				EX_read_data_2	<= ID_read_data_2;
				EX_extension	<= ID_extension;
				EX_inst12_9		<= ID_inst12_9;
				EX_inst8_5		<= ID_inst8_5;
				EX_inst4_1		<= ID_inst4_1;
				
				EX_RegWrite		<= ID_RegWrite;
				EX_MemToReg		<= ID_MemToReg;
				
				EX_Branch		<= ID_Branch;
				EX_MemRead		<= ID_MemRead;
				EX_MemWrite		<= ID_MemWrite;
				
				EX_RegDst		<= ID_RegDst;
				EX_AluOp			<= ID_AluOp;
				EX_AluSrc		<= ID_AluSrc;
				
				EX_Jump			<= ID_Jump;
				
			END IF;
		END IF;
   END PROCESS;
END Behavior;