LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;
USE work.FullPackage.all;

ENTITY HazardDetectionUnit IS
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
END HazardDetectionUnit;

ARCHITECTURE Behavior OF HazardDetectionUnit IS
BEGIN

	PROCESS (IDEX_MemRead, IDEX_rt, IFID_rs, IFID_rt)
	BEGIN
	
		-- Se houver sinal de leitura da memória (lw) no estágio EX para quando
		-- os registradores são iguais ativa a rotina de stall
		IF (IDEX_MemRead = '1' AND
			(IDEX_rt = IFID_rs OR IDEX_rt = IFID_rt)) THEN
				
				PC_Write		<= '0';
				IFID_Write	<= '0';
				Stall			<= '1';
				
		ELSE
		
				PC_Write		<= '1';
				IFID_Write	<= '1';
				Stall			<= '0';
				
		END IF;
	END PROCESS;
END Behavior;		