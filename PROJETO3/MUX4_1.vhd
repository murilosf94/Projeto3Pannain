LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;
USE work.FullPackage.all;

ENTITY MUX4_1 IS
PORT (
	s			: IN STD_LOGIC_VECTOR (1 DOWNTO 0);
	Input_0	: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	Input_1	: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	Input_2	: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	Input_3	: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	
	Output	: OUT STD_LOGIC_VECTOR (15 DOWNTO 0)
);
END MUX4_1;

ARCHITECTURE LogicFunction OF MUX4_1 IS

BEGIN
	PROCESS(s, Input_0, Input_1, Input_2, Input_3)
	BEGIN
		
		CASE s IS
		WHEN "00" =>
			Output <= Input_0;
		WHEN "01" =>
			Output <= Input_1;
		WHEN "10" => 
			Output <= Input_2;
		WHEN "11" =>
			Output <= Input_3;
		END CASE;
	END PROCESS;
	
END LogicFunction;