LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;
USE work.FullPackage.all;

ENTITY ALU IS
PORT (
	A			: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	B			: IN STD_LOGIC_VECTOR (15 DOWNTO 0);
	ALUControl	: IN STD_LOGIC_VECTOR (3 DOWNTO 0);
	Result		: OUT STD_LOGIC_VECTOR (15 DOWNTO 0);
	Zero		: OUT STD_LOGIC
);
END ALU;

ARCHITECTURE LogicFunction OF ALU IS

BEGIN
	PROCESS (A, B, ALUControl)
		
		VARIABLE v_Result : signed(15 DOWNTO 0);
	BEGIN
	
		-- Valores padrão para evitar Latches
		Zero <= '0';
		v_Result := (OTHERS => '0');
		Result <= (OTHERS => '0');
		
		CASE ALUControl IS

			WHEN "0010" => -- ADD
			
				v_Result := signed(A) + signed(B);
				Result   <= std_logic_vector(v_Result);

			WHEN "0110" => -- SUB

				v_Result := signed(A) - signed(B);
				
				Result   <= std_logic_vector(v_Result);
				
				-- 3. Verifica se a VARIÁVEL é zero (agora funciona corretamente)
				IF v_Result = 0 THEN
					Zero <= '1';
				ELSE
					Zero <= '0';
				END IF;				

			WHEN OTHERS =>
				Result <= (OTHERS => '0');

		END CASE;
	END PROCESS;
END LogicFunction;