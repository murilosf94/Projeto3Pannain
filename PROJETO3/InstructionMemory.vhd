LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;
USE work.FullPackage.all;

ENTITY InstructionMemory IS
PORT (
	Address		: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	Instruction : OUT STD_LOGIC_VECTOR (15 DOWNTO 0)
);
END InstructionMemory;

ARCHITECTURE Behavior OF InstructionMemory IS

	TYPE instruction_array IS
		-- Array de instruções
		ARRAY (0 TO 255) OF STD_LOGIC_VECTOR (15 DOWNTO 0);

	CONSTANT rom_data : instruction_array := (
		
-- 0:
    -- ADD $r1, $r1, $r3  -> $r1 = $r1 + 1
    -- Opcode(011) Rs(0001) Rt(0011) Rd(0001) Funct(0)
    0 => "0110001001100010", 

    -- 1:
    -- BEQ $r1, $r2, +2   -> Se $r1 == 3, vá para PC+1+2 = 4 (EXIT)
    -- Opcode(100) Rs(0001) Rt(0010) Offset(00010)
    1 => "1000001001000010", 

    -- 2:
    -- JMP 0              -> Volta para o início do loop
    -- Opcode(101) Address(0000000000000)
    2 => "1010000000000000", 

    -- 3: SLOT DE SEGURANÇA (Branch Delay Slot simulado ou NOP)
    -- NOP
    3 => "0000000000000000", 

    -- 4:
    -- SW $r1, 0($r10)    -> Grava o valor final (3) na memória [50]
    -- Opcode(010) Rs(1010) Rt(0001) Offset(00000)
    4 => "0101010000100000", 

    -- 5:
    -- JMP 5              -> loop programa
    -- Opcode(101) Address(0000000000000)
    5 => "1010000000000000", 

    OTHERS => (OTHERS => '0') -- NOPs no resto da memória
	);
BEGIN
	
	Instruction <= rom_data(to_integer(unsigned(Address)));
	
END Behavior;