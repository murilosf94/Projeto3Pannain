LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;
USE work.FullPackage.all;

ENTITY DataMemory IS
PORT (
	clock			: IN STD_LOGIC;
	MemWrite		: IN STD_LOGIC;
	MemRead		: IN STD_LOGIC;
	Address		: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	Write_data	: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	
	Read_data	: OUT STD_LOGIC_VECTOR (15 DOWNTO 0)
);
END DataMemory;

ARCHITECTURE Behavior OF DataMemory IS

	TYPE memory_array IS
	-- Array da memória
	ARRAY (0 TO 255) OF STD_LOGIC_VECTOR (15 DOWNTO 0);
	
	SIGNAL ram_memory : memory_array := (
		OTHERS => (OTHERS => '0')
	);
	
BEGIN
	PROCESS (MemRead, ram_memory, Address)
	BEGIN
		IF MemRead = '1' THEN
		
			Read_data <= ram_memory(to_integer(unsigned(Address)));
			
		ELSE
			
			Read_data <= (OTHERS => '0');
			
		END IF;
	END PROCESS;
	
	PROCESS(clock)
	BEGIN
		IF rising_edge(clock) THEN
			IF MemWrite = '1' THEN
			
				ram_memory(to_integer(unsigned(Address))) <= Write_data;
				
			END IF;
		END IF;
	END PROCESS;
END Behavior;