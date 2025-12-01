LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.FullPackage.all;

ENTITY ControlUnity IS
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
END ControlUnity;

ARCHITECTURE LogicFunction OF ControlUnity IS

SIGNAL Opcode	: STD_LOGIC_VECTOR ( 2 DOWNTO 0);

BEGIN

	Opcode <= instruction (15 DOWNTO 13);
	
	PROCESS (Opcode)
	BEGIN
		
		CASE Opcode IS
			WHEN "011" => -- Tipo R
				-- Linhas de controle do estágio de escrita do resultado
				RegWrite <= '1';
				MemToReg <= '0';
				
				-- Linhas de controle do estágio de acesso à memória
				Branch	<= '0';
				MemRead	<= '0';
				MemWrite	<= '0';
				
				-- Linhas de controle do estágio de execução/cálculo de endereço
				RegDst	<= '1';
				AluOp		<= "10";
				AluSrc	<= '0';
				
				Jump		<= '0';
			
			WHEN "001" => -- lw
				-- Linhas de controle do estágio de escrita do resultado
				RegWrite <= '1';
				MemToReg <= '1';
				
				-- Linhas de controle do estágio de acesso à memória
				Branch	<= '0';
				MemRead	<= '1';
				MemWrite	<= '0';
				
				-- Linhas de controle do estágio de execução/cálculo de endereço
				RegDst	<= '0';
				AluOp		<= "00";
				AluSrc	<= '1';
				
				Jump		<= '0';
		
			WHEN "010" => -- sw
				-- Linhas de controle do estágio de escrita do resultado
				RegWrite <= '0';
				MemToReg <= '0'; -- X
				
				-- Linhas de controle do estágio de acesso à memória
				Branch	<= '0';
				MemRead	<= '0';
				MemWrite	<= '1';
				
				-- Linhas de controle do estágio de execução/cálculo de endereço
				RegDst	<= '0'; -- X
				AluOp		<= "00";
				AluSrc	<= '1';
				
				Jump		<= '0';
	
			WHEN "100" => -- beq
				-- Linhas de controle do estágio de escrita do resultado
				RegWrite <= '0';
				MemToReg <= '0'; -- X
				
				-- Linhas de controle do estágio de acesso à memória
				Branch	<= '1';
				MemRead	<= '0';
				MemWrite	<= '0';
				
				-- Linhas de controle do estágio de execução/cálculo de endereço
				RegDst	<= '0'; -- X
				AluOp		<= "01";
				AluSrc	<= '0';
				
				Jump		<= '0';
				
			WHEN "101" => -- jmp end
				-- Linhas de controle do estágio de escrita do resultado
				RegWrite <= '0';
				MemToReg <= '0'; -- X
				
				-- Linhas de controle do estágio de acesso à memória
				Branch	<= '0';
				MemRead	<= '0';
				MemWrite	<= '0';
				
				-- Linhas de controle do estágio de execução/cálculo de endereço
				RegDst	<= '0'; -- X
				AluOp		<= "00"; -- X
				AluSrc	<= '0'; -- X
				
				Jump		<= '1';
			
			WHEN OTHERS =>
			
				RegWrite		<= '0';
				MemToReg		<= '0';
				Branch		<= '0';
				MemRead		<= '0';
				MemWrite		<= '0';
				RegDst		<= '0';
				AluOp			<= "00";
				AluSrc		<= '0';
				Jump			<= '0';
				
		END CASE;
	END PROCESS;
END LogicFunction; 