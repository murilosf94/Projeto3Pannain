LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;
USE work.FullPackage.all;

ENTITY ALUControl IS
PORT (
	ALUOp				: IN STD_LOGIC_VECTOR (1 DOWNTO 0);
	funct				: IN STD_LOGIC;
	ALUControlOUT	: OUT STD_LOGIC_VECTOR (3 DOWNTO 0)
);
END ALUControl;

ARCHITECTURE Behavior OF ALUControl IS
BEGIN
	PROCESS(ALUOp, funct)
	BEGIN
	
		CASE ALUOp IS
			WHEN "00" => -- instrução LW/SW
			
				ALUControlOUT <= "0010";
			
			WHEN "01" => -- instrução Desvio igual
				
				ALUControlOUT <= "0110";
				
			WHEN "10" => -- Tipo R
				
				IF funct = '0' THEN -- add
					
					ALUControlOUT <= "0010";
					
				ELSE -- sub
				
					ALUControlOUT <= "0110";
					
				END IF;
				
			WHEN OTHERS =>
			
				ALUControlOUT <= "1111"; -- Não corresponde a nenhuma operação da ALU
				
		END CASE;
	END PROCESS;
END Behavior;
