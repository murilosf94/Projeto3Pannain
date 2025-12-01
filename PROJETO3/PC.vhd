LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.FullPackage.all;

ENTITY PC IS
PORT (
	clock, reset	: IN STD_LOGIC;
	stall				: IN STD_LOGIC;
	Address_in		: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	Address_out		: OUT STD_LOGIC_VECTOR (15 DOWNTO 0)
);
END PC;

ARCHITECTURE Behavior OF PC IS

BEGIN
	
	PROCESS (reset, clock)
   BEGIN
		IF reset = '1' THEN
		
			Address_out	<= (OTHERS => '0');
			
		ELSIF rising_edge(clock) THEN
		
			IF stall = '0' THEN --  no hazard
				
				Address_out <= Address_in;
				
			END IF;
		END IF;
   END PROCESS;
END Behavior;