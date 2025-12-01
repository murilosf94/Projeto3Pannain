LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.FullPackage.all;

ENTITY RegIFID IS
PORT (
	clock, reset, enable	: IN STD_LOGIC;
	instruction				: IN	STD_LOGIC_VECTOR (15 DOWNTO 0);
	pc_add_1					: IN	STD_LOGIC_VECTOR (15 DOWNTO 0);
	ID_instruction			: OUT	STD_LOGIC_VECTOR (15 DOWNTO 0);
	ID_pc_add_1				: OUT	STD_LOGIC_VECTOR (15 DOWNTO 0)
);
END RegIFID;

ARCHITECTURE Behavior OF RegIFID IS

BEGIN
	
	PROCESS (reset, clock)
   BEGIN
		IF reset = '1' THEN
		
			ID_instruction 		<= (OTHERS => '0');
			ID_pc_add_1				<= (OTHERS => '0');
			
		ELSIF rising_edge(clock) THEN
		
			IF enable = '1' THEN -- Libera a entrada de dados
				
				ID_instruction	<= instruction;
				ID_pc_add_1		<= pc_add_1;
				
			END IF;
		END IF;
   END PROCESS;
END Behavior;