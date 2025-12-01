LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;
USE work.FullPackage.all;

ENTITY MUX2_1_4_regs IS
PORT (
	s			: IN STD_LOGIC;
	Input_1	: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
	Input_2	: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
	
	Output	: OUT STD_LOGIC_VECTOR (3 DOWNTO 0)
);
END MUX2_1_4_regs;

ARCHITECTURE LogicFunction OF MUX2_1_4_regs IS

BEGIN
	PROCESS(s, Input_1, Input_2)
	BEGIN
		IF s = '0' THEN
			Output <= Input_1;
		ELSE
			Output <= Input_2;
		END IF;
	END PROCESS;
	
END LogicFunction;