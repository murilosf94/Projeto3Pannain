LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;
USE work.FullPackage.all;

ENTITY ForwardUnity IS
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
END ForwardUnity;

ARCHITECTURE Behavior OF ForwardUnity IS

BEGIN
	PROCESS (IDEX_rs, IDEX_rt, EXMEM_rd, MEMWB_rd, EXMEM_RegWrite, MEMWB_RegWrite)
	BEGIN
		
		-- Hazard EX/MEM entre rs e rd
		IF (EXMEM_RegWrite = '1'
		AND (EXMEM_rd /= "0000")
		AND (EXMEM_rd = IDEX_rs)) THEN
		
			ForwardA <= "10";

		ELSIF (MEMWB_RegWrite = '1'
		AND (MEMWB_rd /= "0000")
		AND (MEMWB_rd = IDEX_rs)) THEN
			
			ForwardA <= "01";
		
		ELSE
			
			ForwardA <= "00";
		
		END IF;
		
		-- Hazard MEM/WB entre rt e rd
		IF (EXMEM_RegWrite = '1'
		AND (EXMEM_rd /= "0000")
		AND (EXMEM_rd = IDEX_rt)) THEN
		
			ForwardB <= "10";
			
		ELSIF (MEMWB_RegWrite = '1'
		AND (MEMWB_rd /= "0000")
		AND (MEMWB_rd = IDEX_rt)) THEN
			
			ForwardB <= "01";
			
		ELSE
			
			ForwardB <= "00";
			
		END IF;
		
	END PROCESS;
END Behavior;