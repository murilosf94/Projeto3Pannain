LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;
USE work.FullPackage.all;

ENTITY Registers IS
PORT (
	clock			: IN STD_LOGIC;
	read_reg_1	: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
	read_reg_2	: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
	write_reg	: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
	write_data	: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	
	read_data_1	: OUT STD_LOGIC_VECTOR (15 DOWNTO 0);
	read_data_2	: OUT STD_LOGIC_VECTOR (15 DOWNTO 0);
	
	
	debug_addr : IN  STD_LOGIC_VECTOR(3 DOWNTO 0); -- Vem dos Switches
   debug_data : OUT STD_LOGIC_VECTOR(15 DOWNTO 0); -- Vai para os HEX
	 
	 
	RegWrite		: IN STD_LOGIC
);
END Registers;

ARCHITECTURE Behavior OF Registers IS

	TYPE registers_array IS
		-- Array de registradores
		ARRAY (0 TO 15) OF STD_LOGIC_VECTOR (15 DOWNTO 0);

	-- Sinal de armazenamento
	SIGNAL reg : registers_array := (
		
	 0 => (OTHERS => '0'), 
    1 => std_logic_vector(to_unsigned(0, 16)),  -- $r1 = 0 (Contador)
    2 => std_logic_vector(to_unsigned(3, 16)),  -- $r2 = 3 (Limite)
    3 => std_logic_vector(to_unsigned(1, 16)),  -- $r3 = 1 (Passo)
    10 => std_logic_vector(to_unsigned(50, 16)),-- $r10 = 50 (Endereço RAM)
    OTHERS => (OTHERS => '0')
	);
	
BEGIN
   read_data_1 <= reg(to_integer(unsigned(read_reg_1)));
   read_data_2 <= reg(to_integer(unsigned(read_reg_2)));
	
	debug_data  <= reg(to_integer(unsigned(debug_addr)));
	
	PROCESS (clock)
   BEGIN
		-- Escreve na primeira metade do ciclo do clock
		IF rising_edge(clock) THEN
			IF (RegWrite = '1') THEN
			
				reg(to_integer(unsigned(write_reg))) <= write_data;
				
			END IF;
		END IF;
				
   END PROCESS;
END Behavior;