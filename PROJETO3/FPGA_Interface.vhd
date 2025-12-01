LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY FPGA_Interface IS
PORT (
    CLOCK_50 : IN STD_LOGIC;           -- Clock da placa (50MHz)
    SW       : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
    
    -- Displays de 7 Segmentos
    HEX0, HEX1, HEX2, HEX3 : OUT STD_LOGIC_VECTOR(6 DOWNTO 0);
    
    HEX6, HEX7 : OUT STD_LOGIC_VECTOR(6 DOWNTO 0)
);
END FPGA_Interface;

ARCHITECTURE Structure OF FPGA_Interface IS

    -- Sinais Internos
    SIGNAL s_slow_clock : STD_LOGIC;
    SIGNAL s_reset      : STD_LOGIC;
    
    -- Sinais de monitoramento (Saídas do processador)
    SIGNAL w_PC_Full    : STD_LOGIC_VECTOR(15 DOWNTO 0);
    SIGNAL w_Reg_Content   : STD_LOGIC_VECTOR(15 DOWNTO 0);

    -- Componentes
    COMPONENT ClockDivider IS
        PORT (clk_50Mhz : IN STD_LOGIC; reset : IN STD_LOGIC; clk_1Hz : OUT STD_LOGIC);
    END COMPONENT;

    COMPONENT PipelineProcessor IS
    PORT (
		  clock              : IN STD_LOGIC;
        reset              : IN STD_LOGIC;
        debug_Reg_Selector : IN  STD_LOGIC_VECTOR(3 DOWNTO 0); -- NOVO
        debug_Reg_Value    : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);-- NOVO
        debug_PC           : OUT STD_LOGIC_VECTOR(15 DOWNTO 0)
	 );
    END COMPONENT;

    COMPONENT SevenSegDecoder IS
        PORT (binInput : IN STD_LOGIC_VECTOR(3 DOWNTO 0); segments : OUT STD_LOGIC_VECTOR(6 DOWNTO 0));
    END COMPONENT;

BEGIN

    s_reset <= SW(0);

    -- Instância do Divisor de Clock
    U_ClockDiv : ClockDivider PORT MAP (
        clk_50Mhz => CLOCK_50,
        reset     => s_reset,
        clk_1Hz   => s_slow_clock
    );

    -- Instância do Processador (Rodando a 1Hz)
    U_Processor : PipelineProcessor PORT MAP (
        clock            => s_slow_clock,
        reset            => s_reset,
        debug_Reg_Selector => SW(4 DOWNTO 1), 
        debug_Reg_Value    => w_Reg_Content,
        debug_PC         => w_PC_Full
    );

    -- Displays da ULA (HEX 0 a 3) - Mostra os 16 bits completos
    Dec_HEX0 : SevenSegDecoder PORT MAP (w_Reg_Content(3 DOWNTO 0),   HEX0);
    Dec_HEX1 : SevenSegDecoder PORT MAP (w_Reg_Content(7 DOWNTO 4),   HEX1);
    Dec_HEX2 : SevenSegDecoder PORT MAP (w_Reg_Content(11 DOWNTO 8),  HEX2);
    Dec_HEX3 : SevenSegDecoder PORT MAP (w_Reg_Content(15 DOWNTO 12), HEX3);

    -- Displays do PC (HEX 6 e 7) - Mostra os 8 bits inferiores
    Dec_HEX6 : SevenSegDecoder PORT MAP (w_PC_Full(3 DOWNTO 0), HEX6);
    Dec_HEX7 : SevenSegDecoder PORT MAP (w_PC_Full(7 DOWNTO 4), HEX7);


END Structure;