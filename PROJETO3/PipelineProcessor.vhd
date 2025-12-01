LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;
USE work.FullPackage.all;

ENTITY PipelineProcessor IS
PORT (
	clock : IN STD_LOGIC;
	reset : IN STD_LOGIC; 
	debug_Reg_Selector: IN  STD_LOGIC_VECTOR(3 DOWNTO 0); -- Entrada (Switches)
   debug_Reg_Value   : OUT STD_LOGIC_VECTOR(15 DOWNTO 0); -- Saída (Para HEX)
	
	debug_PC         : OUT STD_LOGIC_VECTOR(15 DOWNTO 0)
);
END PipelineProcessor;

ARCHITECTURE Behavior OF PipelineProcessor IS

-- ==================== SINAIS GERAIS ==================== --
SIGNAL bar_reg_destiny      : STD_LOGIC_VECTOR(3 DOWNTO 0); -- Sinal de retorno do WB
SIGNAL bar_data_destiny     : STD_LOGIC_VECTOR(15 DOWNTO 0); -- Sinal de retorno do WB
SIGNAL bar_WB_RegWrite      : STD_LOGIC; -- Sinal de retorno do WB

-- ==================== SINAIS DE CONTROLE ==================== -- 
	-- WB	
SIGNAL RegWrite				: STD_LOGIC;
SIGNAL MemToReg				: STD_LOGIC;
	
	-- MEM
SIGNAL Branch				: STD_LOGIC;
SIGNAL MemRead				: STD_LOGIC;
SIGNAL MemWrite				: STD_LOGIC;
	
	-- EX
SIGNAL RegDst				: STD_LOGIC;
SIGNAL AluOp				: STD_LOGIC_VECTOR (1 DOWNTO 0);
SIGNAL ALUSrc				: STD_LOGIC;
	
	-- Jump	
SIGNAL Jump					: STD_LOGIC;


-- ============================================================ --
-- ======================== ESTÁGIO IF ======================== --
-- ============================================================ --

SIGNAL bar_pc_add_1 		: STD_LOGIC_VECTOR (15 DOWNTO 0); 
SIGNAL bar_pc_branch 		: STD_LOGIC_VECTOR (15 DOWNTO 0); 
SIGNAL bar_mux_to_pc		: STD_LOGIC_VECTOR (15 DOWNTO 0); 
SIGNAL bar_instruction		: STD_LOGIC_VECTOR (15 DOWNTO 0); 
SIGNAL bar_cur_pc			: STD_LOGIC_VECTOR (15 DOWNTO 0); 

SIGNAL bar_IFIDEnable		: STD_LOGIC := '1'; -- Permite escrita no registrador IF/ID
SIGNAL bar_IFFlush			: STD_LOGIC; -- Sinaliza a existência de stall

-- Sinais de saída do IF/ID
SIGNAL bar_ID_instruction	: STD_LOGIC_VECTOR (15 DOWNTO 0);
SIGNAL bar_ID_pc_add_1		: STD_LOGIC_VECTOR (15 DOWNTO 0);

-- ============================================================ --
-- ======================== ESTÁGIO ID ======================== --
-- ============================================================ --

SIGNAL bar_read_data_1      : STD_LOGIC_VECTOR(15 DOWNTO 0);
SIGNAL bar_read_data_2      : STD_LOGIC_VECTOR(15 DOWNTO 0);
SIGNAL bar_extension        : STD_LOGIC_VECTOR(15 DOWNTO 0);

-- Sinais auxiliares para os campos da instrução
SIGNAL bar_inst8_5          : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL bar_inst4_1          : STD_LOGIC_VECTOR(3 DOWNTO 0);

-- Sinais de controle ID (para conectar com RegIDEX)
SIGNAL bar_ID_RegWrite      : STD_LOGIC;
SIGNAL bar_ID_MemToReg      : STD_LOGIC;
SIGNAL bar_ID_Branch        : STD_LOGIC;
SIGNAL bar_ID_MemRead       : STD_LOGIC;
SIGNAL bar_ID_MemWrite      : STD_LOGIC;
SIGNAL bar_ID_RegDst        : STD_LOGIC;
SIGNAL bar_ID_AluOp         : STD_LOGIC_VECTOR(1 DOWNTO 0);
SIGNAL bar_ID_ALUSrc        : STD_LOGIC;
SIGNAL bar_ID_Jump          : STD_LOGIC;

SIGNAL bar_jump_address : STD_LOGIC_VECTOR(15 DOWNTO 0);
SIGNAL bar_final_next_pc : STD_LOGIC_VECTOR(15 DOWNTO 0);

-- Sinais internos para Registradores (Correção de Typos)
--SIGNAL bar_read_reg_1		: STD_LOGIC_VECTOR (3 DOWNTO 0);
--SIGNAL bar_read_reg_2		: STD_LOGIC_VECTOR (3 DOWNTO 0); -- (CORRIGIDO: Underscore adicionado)
--SIGNAL bar_write_reg		: STD_LOGIC_VECTOR (3 DOWNTO 0); -- (CORRIGIDO: Ponto e vírgula)
--SIGNAL bar_write_data		: STD_LOGIC_VECTOR (15 DOWNTO 0);


-- Entradas do registrador ID/EX (Saídas do ID)
SIGNAL bar_EX_pc_add_1		: STD_LOGIC_VECTOR (15 DOWNTO 0);
SIGNAL bar_EX_read_data_1	: STD_LOGIC_VECTOR (15 DOWNTO 0);
SIGNAL bar_EX_read_data_2	: STD_LOGIC_VECTOR (15 DOWNTO 0);
SIGNAL bar_EX_extension		: STD_LOGIC_VECTOR (15 DOWNTO 0);
SIGNAL bar_EX_inst12_9		: STD_LOGIC_VECTOR (3 DOWNTO 0);
SIGNAL bar_EX_inst8_5		: STD_LOGIC_VECTOR (3 DOWNTO 0);
SIGNAL bar_EX_inst4_1		: STD_LOGIC_VECTOR (3 DOWNTO 0);

-- Saídas de controle do EX (Saídas do RegIDEX)
SIGNAL bar_EX_RegWrite		: STD_LOGIC;
SIGNAL bar_EX_MemToReg		: STD_LOGIC;
SIGNAL bar_EX_Branch		: STD_LOGIC;
SIGNAL bar_EX_MemRead		: STD_LOGIC;
SIGNAL bar_EX_MemWrite		: STD_LOGIC;
SIGNAL bar_EX_RegDst		: STD_LOGIC;
SIGNAL bar_EX_AluOp			: STD_LOGIC_VECTOR (1 DOWNTO 0);
SIGNAL bar_EX_ALUSrc		: STD_LOGIC;
SIGNAL bar_EX_Jump			: STD_LOGIC; -- (CORRIGIDO: Ponto e vírgula adicionado)


-- ============================================================ --
-- ======================== ESTÁGIO EX ======================== --
-- ============================================================ --

SIGNAL bar_ForwardA         : STD_LOGIC_VECTOR(1 DOWNTO 0);
SIGNAL bar_ForwardB         : STD_LOGIC_VECTOR(1 DOWNTO 0);
SIGNAL bar_EX_RegDst_Result : STD_LOGIC_VECTOR(3 DOWNTO 0); -- Saída do Mux RegDst

SIGNAL bar_ALU_InputA       : STD_LOGIC_VECTOR(15 DOWNTO 0);
SIGNAL bar_ALU_InputB_Temp  : STD_LOGIC_VECTOR(15 DOWNTO 0); -- Saída do Mux ForwardB
SIGNAL bar_ALU_InputB       : STD_LOGIC_VECTOR(15 DOWNTO 0); -- Saída do Mux ALUSrc

SIGNAL bar_ALUControl       : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL bar_Zero             : STD_LOGIC;
SIGNAL bar_ALU_Result       : STD_LOGIC_VECTOR(15 DOWNTO 0);

SIGNAL bar_EX_Branch_Result : STD_LOGIC_VECTOR(15 DOWNTO 0); -- Calculado no EX

-- Saídas do registrador EX/MEM (Entradas do MEM)
SIGNAL bar_MEM_Branch_Result	: STD_LOGIC_VECTOR (15 DOWNTO 0);
SIGNAL bar_MEM_Zero				: STD_LOGIC;
SIGNAL bar_MEM_ALU_result		: STD_LOGIC_VECTOR (15 DOWNTO 0);
SIGNAL bar_MEM_read_data_2		: STD_LOGIC_VECTOR (15 DOWNTO 0);
SIGNAL bar_MEM_RegDst_Result	: STD_LOGIC_VECTOR (3 DOWNTO 0); -- Rd no MEM

-- Sinais de controle MEM (Saídas do RegEXMEM)
SIGNAL bar_MEM_RegWrite		: STD_LOGIC;
SIGNAL bar_MEM_MemToReg		: STD_LOGIC;
SIGNAL bar_MEM_Branch		: STD_LOGIC;
SIGNAL bar_MEM_MemRead		: STD_LOGIC;
SIGNAL bar_MEM_MemWrite		: STD_LOGIC;

-- ============================================================ --
-- ======================== ESTÁGIO MEM ======================== --
-- ============================================================ --

SIGNAL bar_read_data_memory : STD_LOGIC_VECTOR(15 DOWNTO 0); -- Dado lido da memória
SIGNAL bar_PCSrc            : STD_LOGIC; -- Decisão do Branch (AND gate)

-- ==================== SINAIS ESTÁGIO WB (Saídas do RegMEMWB) ==================== --
SIGNAL bar_WB_read_data     : STD_LOGIC_VECTOR(15 DOWNTO 0);
SIGNAL bar_WB_ALU_result    : STD_LOGIC_VECTOR(15 DOWNTO 0);

SIGNAL bar_WB_MemToReg      : STD_LOGIC;

-- ============================================================ --
-- ======================== ESTÁGIO WB ======================== --
-- ============================================================ --

SIGNAL bar_WB_RegDst_Result : STD_LOGIC_VECTOR(3 DOWNTO 0); -- Rd no WB

-- ==================== SINAIS HAZARD UNIT ==================== --
SIGNAL bar_PC_Write     : STD_LOGIC; -- 1=Escreve, 0=Trava
SIGNAL bar_IFID_Write   : STD_LOGIC; -- 1=Escreve, 0=Trava
SIGNAL bar_Stall_Mux    : STD_LOGIC; -- 1=Inserir Bolha (NOP), 0=Normal

-- Sinais "Filtrados" para o RegIDEX (Se Stall=1, eles viram 0)
SIGNAL mux_ID_RegWrite  : STD_LOGIC;
SIGNAL mux_ID_MemToReg  : STD_LOGIC;
SIGNAL mux_ID_Branch    : STD_LOGIC;
SIGNAL mux_ID_MemRead   : STD_LOGIC;
SIGNAL mux_ID_MemWrite  : STD_LOGIC;
SIGNAL mux_ID_RegDst    : STD_LOGIC;
SIGNAL mux_ID_AluOp     : STD_LOGIC_VECTOR(1 DOWNTO 0);
SIGNAL mux_ID_ALUSrc    : STD_LOGIC;
SIGNAL mux_ID_Jump      : STD_LOGIC;





-- Tentando consertar erro lógico
SIGNAL bar_IDFlush : STD_LOGIC;
SIGNAL bar_EXFlush : STD_LOGIC;
SIGNAL bar_instruction_filtered : STD_LOGIC_VECTOR (15 DOWNTO 0);


BEGIN

-- ============================================================ --
-- ================== PORT MAP DO ESTÁGIO IF ================== --
-- ============================================================ --

bar_pc_add_1 <= std_logic_vector(unsigned(bar_cur_pc) + 1);

processor_mux_to_PC	: MUX2_1 PORT MAP (
	s			=> bar_PCSrc,
	Input_1		=> bar_MEM_Branch_Result,
	Input_2		=> bar_pc_add_1,
	Output		=> bar_mux_to_pc
);

bar_final_next_pc <= bar_jump_address WHEN bar_ID_Jump = '1' ELSE bar_mux_to_pc;

processor_pc : PC PORT MAP (
	clock		=> clock,
	reset		=> reset,
	stall		=> NOT bar_PC_Write,
	Address_in	=> bar_final_next_pc,
	Address_out	=> bar_cur_pc
);

processor_InstructionMemory : InstructionMemory PORT MAP (
	Address		=> bar_cur_pc,			
	Instruction	=> bar_instruction
);

bar_IFFlush <= bar_PCSrc OR bar_ID_Jump;
bar_instruction_filtered <= (OTHERS => '0') WHEN bar_IFFlush = '1' ELSE bar_instruction;
bar_IDFlush <= bar_PCSrc;  -- Flush ID quando branch é tomado
bar_EXFlush <= bar_PCSrc;  -- Flush EX quando branch é tomado

processor_regIFID : RegIFID PORT MAP (
	clock				=> clock,
	reset				=> reset OR bar_IFFlush,
	enable			=> bar_IFID_Write,
	instruction		=> bar_instruction_filtered, --	instruction		=> bar_instruction,
	pc_add_1			=> bar_pc_add_1,
	ID_instruction	=> bar_ID_instruction,
	ID_pc_add_1		=> bar_ID_pc_add_1
);




-- ============================================================ --
-- ================== PORT MAP DO ESTÁGIO ID ================== --
-- ============================================================ --

-- Sinais auxiliares
bar_inst8_5 <= bar_ID_instruction(8 DOWNTO 5);
bar_inst4_1 <= bar_ID_instruction(4 DOWNTO 1);
bar_extension <= std_logic_vector(resize(signed(bar_ID_instruction(4 DOWNTO 0)), 16)); -- Extensão de sinal
bar_jump_address <= bar_ID_pc_add_1(15 DOWNTO 13) & bar_ID_instruction(12 DOWNTO 0);

-- Conexão direta dos sinais de controle da ControlUnity para os sinais internos (bar_ID_...)
bar_ID_RegWrite <= RegWrite;
bar_ID_MemToReg <= MemToReg;
bar_ID_Branch   <= Branch;
bar_ID_MemRead  <= MemRead;
bar_ID_MemWrite <= MemWrite;
bar_ID_RegDst   <= RegDst;
bar_ID_AluOp    <= AluOp;
bar_ID_ALUSrc   <= ALUSrc;
bar_ID_Jump     <= Jump;


processor_controlUnity	: ControlUnity PORT MAP (

	instruction	=> bar_ID_instruction,

-- Armazenamento dos sinais de controle
	-- WB	
	RegWrite	=> RegWrite,
	MemToReg	=> MemToReg,
	
	-- MEM
	Branch		=> Branch,
	MemRead		=> MemRead,
	MemWrite	=> MemWrite,
	
	-- EX
	RegDst		=> RegDst,
	AluOp		=> AluOp,
	ALUSrc		=> ALUSrc,
	
	-- Jump
	Jump		=> Jump

);


processor_registers : Registers PORT MAP (
	clock		=> clock,
	read_reg_1	=> bar_ID_instruction (12 DOWNTO 9),
	read_reg_2	=> bar_ID_instruction (8 DOWNTO 5),
	write_reg	=> bar_reg_destiny,   -- Vem do WB
	write_data	=> bar_data_destiny,  -- Vem do WB
	
	read_data_1	=> bar_read_data_1,
	read_data_2	=> bar_read_data_2,
	
	debug_addr => debug_Reg_Selector, -- Conecta na entrada do Top Level
   debug_data => debug_Reg_Value,    -- Conecta na saída do Top Level
	
	RegWrite	=> bar_WB_RegWrite    -- Vem do WB

);


processor_regIDEX : RegIDEX PORT MAP (
	clock			=> clock,
	reset			=> reset OR bar_IDFlush,
	enable			=> '1',
	
-- Entradas do registrador de pipeline
	ID_pc_add_1		=> bar_ID_pc_add_1,
	ID_read_data_1	=> bar_read_data_1,
	ID_read_data_2	=> bar_read_data_2,
	ID_extension	=> bar_extension,
    
	ID_inst12_9		=> bar_ID_instruction (12 DOWNTO 9), 
	ID_inst8_5		=> bar_inst8_5, -- rt
	ID_inst4_1		=> bar_inst4_1, -- rd
	
-- Armazenamento dos sinais de controle
	-- WB	
	ID_RegWrite		=> mux_ID_RegWrite,
	ID_MemToReg		=> mux_ID_MemToReg,

	-- MEM
	ID_Branch		=> mux_ID_Branch,
	ID_MemRead		=> mux_ID_MemRead,
	ID_MemWrite		=> mux_ID_MemWrite,
	
	-- EX
	ID_RegDst		=> mux_ID_RegDst,
	ID_AluOp		=> mux_ID_AluOp,
	ID_ALUSrc		=> mux_ID_ALUSrc,
	
	ID_Jump			=> mux_ID_Jump,
	
	-- WB	
	EX_RegWrite		=> bar_EX_RegWrite,
	EX_MemToReg		=> bar_EX_MemToReg,
	
	-- MEM
	EX_Branch		=> bar_EX_Branch,
	EX_MemRead		=> bar_EX_MemRead,
	EX_MemWrite		=> bar_EX_MemWrite,
	
	-- EX
	EX_RegDst		=> bar_EX_RegDst,
	EX_AluOp		=> bar_EX_AluOp,
	EX_ALUSrc		=> bar_EX_ALUSrc,
	
	EX_Jump			=> bar_EX_Jump,
	
-- Saídas do estágio ID
	EX_pc_add_1		=> bar_EX_pc_add_1,
	EX_read_data_1	=> bar_EX_read_data_1,
	EX_read_data_2	=> bar_EX_read_data_2,
	EX_extension	=> bar_EX_extension,
	EX_inst12_9		=> bar_EX_inst12_9,
	EX_inst8_5		=> bar_EX_inst8_5,
	EX_inst4_1		=> bar_EX_inst4_1
);

-- ============================================================ --
-- ================== PORT MAP DO ESTÁGIO EX ================== --
-- ============================================================ --

-- Mux RegDst: Escolhe o registrador de destino (Rt ou Rd)
processor_mux_to_reg_dst : MUX2_1_4_regs PORT MAP (
	s			=> bar_EX_RegDst,
    -- Se RegDst=0, escreve em Rt (Input 2). Se RegDst=1, escreve em Rd (Input 1).
	Input_1		=> bar_EX_inst4_1, -- Rd
	Input_2		=> bar_EX_inst8_5, -- Rt
	
	Output		=> bar_EX_RegDst_Result
);

-- Forwarding Unit
processor_forwardUnity : ForwardUnity PORT MAP (
	IDEX_rs			=> bar_EX_inst12_9,	
	IDEX_rt			=> bar_EX_inst8_5,
	
	EXMEM_rd		=> bar_MEM_RegDst_Result, -- Rd no MEM			
	MEMWB_rd		=> bar_WB_RegDst_Result,  -- Rd no WB
	
	EXMEM_RegWrite	=> bar_MEM_RegWrite,
	MEMWB_RegWrite	=> bar_WB_RegWrite,
	
	ForwardA		=> bar_ForwardA,
	ForwardB		=> bar_ForwardB
);

-- Mux ForwardA (Entrada A da ULA)
processor_mux_to_A : MUX4_1 PORT MAP (
	s 				=> bar_ForwardA,
	Input_0			=> bar_EX_read_data_1, -- Sem forward
	Input_1			=> bar_data_destiny,   -- Forward do WB
	Input_2			=> bar_MEM_ALU_result, -- Forward do MEM 
	Input_3			=> (OTHERS => '0'),
    Output          => bar_ALU_InputA
);

-- Mux ForwardB (Entrada B da ULA - antes do Mux ALUSrc)
processor_mux_to_B_forward : MUX4_1 PORT MAP (
    s               => bar_ForwardB,
    Input_0         => bar_EX_read_data_2, -- Sem forward
    Input_1         => bar_data_destiny,   -- Forward do WB
    Input_2         => bar_MEM_ALU_result, -- Forward do MEM
    Input_3         => (OTHERS => '0'),
    Output          => bar_ALU_InputB_Temp
);

-- Mux ALUSrc (Escolhe entre Registrador ou Imediato)
processor_mux_ALUSrc : MUX2_1 PORT MAP (
    s           => bar_EX_ALUSrc,
    Input_1     => bar_EX_extension,
    Input_2     => bar_ALU_InputB_Temp,
    Output      => bar_ALU_InputB
);

-- ALU Control
processor_ALUControl : ALUControl PORT MAP (
    ALUOp           => bar_EX_AluOp,
    funct           => bar_EX_extension(0), -- Bit 0 do imediato (funct)
    ALUControlOUT   => bar_ALUControl
);

-- ALU
processor_ALU : ALU PORT MAP (
    A           => bar_ALU_InputA,
    B           => bar_ALU_InputB,
    ALUControl  => bar_ALUControl,
    Result      => bar_ALU_Result,
    Zero        => bar_Zero
);

-- Calculo do Branch (PC + 1 + Offset)
bar_EX_Branch_Result <= std_logic_vector(unsigned(bar_EX_pc_add_1) + unsigned(bar_EX_extension));


processor_regEXMEM : RegEXMEM PORT MAP (
	clock				=> clock,
	reset				=> reset OR bar_EXFlush,
	enable				=> '1',
-- Entradas do registrador de pipeline
	EX_Branch_Result	=> bar_EX_Branch_Result,
	EX_Zero				=> bar_Zero,           -- Saída da ULA
	EX_ALU_result		=> bar_ALU_Result,     -- Saída da ULA
	EX_read_data_2		=> bar_ALU_InputB_Temp,-- Dado B (para Store Word), usamos o valor após forward B
	EX_RegDst_Result	=> bar_EX_RegDst_Result,
	
-- Armazenamento dos sinais de controle
	-- WB	
	EX_RegWrite			=> bar_EX_RegWrite,
	EX_MemToReg			=> bar_EX_MemToReg,
	
	-- MEM
	EX_Branch			=> bar_EX_Branch,
	EX_MemRead			=> bar_EX_MemRead,
	EX_MemWrite			=> bar_EX_MemWrite,
	
	
	-- WB	
	MEM_RegWrite		=> bar_MEM_RegWrite,
	MEM_MemToReg		=> bar_MEM_MemToReg,
	
	-- MEM
	MEM_Branch			=> bar_MEM_Branch,
	MEM_MemRead			=> bar_MEM_MemRead,
	MEM_MemWrite		=> bar_MEM_MemWrite,
	
	
-- Saídas do registrador de pipeline
	MEM_Branch_Result	=> bar_MEM_Branch_Result,
	MEM_Zero			=> bar_MEM_Zero,
	MEM_ALU_result		=> bar_MEM_ALU_result,
	MEM_read_data_2		=> bar_MEM_read_data_2,
	MEM_RegDst_Result	=> bar_MEM_RegDst_Result

);

-- ============================================================ --
-- ================== PORT MAP DO ESTÁGIO MEM ================== --
-- ============================================================ --


bar_PCSrc <= bar_MEM_Branch AND bar_MEM_Zero;

processor_dataMemory : DataMemory PORT MAP (
	clock		=> clock,
	MemWrite	=> bar_MEM_MemWrite,
	MemRead		=> bar_MEM_MemRead,
	Address		=> bar_MEM_ALU_result,
	Write_data	=> bar_MEM_read_data_2,
	
	Read_data	=> bar_read_data_memory
);


processor_regMEMWB : RegMEMWB PORT MAP (
	clock				=> clock,
	reset				=> reset,
	enable				=> '1',
-- Entradas do registrador de pipeline
	MEM_read_data		=> bar_read_data_memory,
	MEM_ALU_result		=> bar_MEM_ALU_result,
	MEM_RegDst_Result	=> bar_MEM_RegDst_Result,
	
-- Armazenamento dos sinais de controle
	-- WB	
	MEM_RegWrite		=> bar_MEM_RegWrite, -- vai voltar para o banco de registradores
	MEM_MemToReg		=> bar_MEM_MemToReg,
	
	-- WB	
	WB_RegWrite			=> bar_WB_RegWrite,
	WB_MemToReg			=> bar_WB_MemToReg,
	
	
-- Saídas do registrador de pipeline
	WB_read_data		=> bar_WB_read_data,
	WB_ALU_result		=> bar_WB_ALU_result,
	WB_RegDst_Result	=> bar_WB_RegDst_Result -- volta para o banco de registradores
);


-- ============================================================ --
-- ================== PORT MAP DO ESTÁGIO WB ================== --
-- ============================================================ --


processor_mux_WB : MUX2_1 PORT MAP (
	
	s 			=> bar_WB_MemToReg,
	Input_1		=> bar_WB_read_data,
	Input_2		=> bar_WB_ALU_result,
	
	Output		=> bar_data_destiny
);

bar_reg_destiny <= bar_WB_RegDst_Result;

-- ================== PORT MAP HAZARD UNIT ================== --

processor_HazardUnit : HazardDetectionUnit PORT MAP (
    -- Entradas (Olhando para o estágio EX e para o ID atual)
    IDEX_MemRead => bar_EX_MemRead,   -- A instrução anterior é um LW?
    IDEX_rt      => bar_EX_inst8_5,   -- O destino do LW (Rt)
    
    IFID_rs      => bar_ID_instruction(12 DOWNTO 9),
    IFID_rt      => bar_ID_instruction(8 DOWNTO 5),
    
    -- Saídas (Controle de Stall)
    PC_Write     => bar_PC_Write,   -- Vai para o PC
    IFID_Write   => bar_IFID_Write, -- Vai para o RegIFID
    Stall	     => bar_Stall_Mux   -- Usado abaixo para zerar controles
);

	mux_ID_RegWrite <= '0' WHEN bar_Stall_Mux = '1' ELSE bar_ID_RegWrite;
	mux_ID_MemToReg <= '0' WHEN bar_Stall_Mux = '1' ELSE bar_ID_MemToReg;
	mux_ID_Branch   <= '0' WHEN bar_Stall_Mux = '1' ELSE bar_ID_Branch;
	mux_ID_MemRead  <= '0' WHEN bar_Stall_Mux = '1' ELSE bar_ID_MemRead;
	mux_ID_MemWrite <= '0' WHEN bar_Stall_Mux = '1' ELSE bar_ID_MemWrite;
	mux_ID_RegDst   <= '0' WHEN bar_Stall_Mux = '1' ELSE bar_ID_RegDst;
	mux_ID_AluOp    <= "00" WHEN bar_Stall_Mux = '1' ELSE bar_ID_AluOp;
	mux_ID_ALUSrc   <= '0' WHEN bar_Stall_Mux = '1' ELSE bar_ID_ALUSrc;
	mux_ID_Jump     <= '0' WHEN bar_Stall_Mux = '1' ELSE bar_ID_Jump;


	debug_PC <= bar_cur_pc;

END Behavior;