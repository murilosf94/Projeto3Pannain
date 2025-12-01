LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY ClockDivider IS
PORT (
    clk_50Mhz : IN  STD_LOGIC;
    reset     : IN  STD_LOGIC;
    clk_1Hz   : OUT STD_LOGIC
);
END ClockDivider;

ARCHITECTURE Behavior OF ClockDivider IS
    -- 50.000.000 ciclos / 2 = 25.000.000 para inverter o sinal
    CONSTANT max_count : integer := 25000000; 
    SIGNAL count       : integer range 0 to max_count := 0;
    SIGNAL clk_state   : STD_LOGIC := '0';
BEGIN
    PROCESS (clk_50Mhz, reset)
    BEGIN
        IF reset = '1' THEN
            count <= 0;
            clk_state <= '0';
        ELSIF rising_edge(clk_50Mhz) THEN
            IF count = max_count THEN
                count <= 0;
                clk_state <= NOT clk_state; -- Inverte o clock (Pisca)
            ELSE
                count <= count + 1;
            END IF;
        END IF;
    END PROCESS;
    
    clk_1Hz <= clk_state;
END Behavior;