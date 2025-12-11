library ieee;
use IEEE.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_signed.all;

entity mips is
    port(
        reset, slow_clock, fast_clock   : in std_logic;
        MIPS_IFID_ALUSRC                : out std_logic;
        MIPS_IFID_PC_PLUS_FOUR          : out std_logic;
        MIPS_IDEX_ALUSRC                : out std_logic;
        MIPS_IDEX_REGDST                : out std_logic;
        MIPS_IDEX_READ_DATA1            : out std_logic;
        MIPS_IDEX_READ_DATA2            : out std_logic;
        MIPS_IDEX_SIGN_EXT_IMM          : out std_logic;
        MIPS_IDEX_INSTR_20_16           : out std_logic;
        MIPS_IDEX_INSTR_15_11           : out std_logic;
        MIPS_EXMEM_MEMREAD              : out std_logic;
        MIPS_EXMEM_MEMWRITE             : out std_logic;
        MIPS_EXMEM_BRANCH               : out std_logic;
        MIPS_EXMEM_ALU_ZERO_BIT         : out std_logic;
        MIPS_EXMEM_ALU_RESULT           : out std_logic;
        MIPS_EXMEM_MEMORY_WRITE_DATA    : out std_logic;
        MIPS_EXMEM_WRITE_REGISTER       : out std_logic;
        MIPS_MEMWB_REG_WRITE            : out std_logic;
        MIPS_MEMWB_MEMTOREG             : out std_logic;
        MIPS_MEMWB_MEMORY_READ_DATA     : out std_logic;
        MIPS_MEMWB_ALURESULT            : out std_logic;
        MIPS_MEMWB_WRITE_REGISTER       : out std_logic;
    );
end mips;

architecture arch of mips is
-- declare components (modules)
    component mips_rom
        PORT
        (
            address		: IN STD_LOGIC_VECTOR (5 DOWNTO 0);
            clock		: IN STD_LOGIC  := '1';
            q		    : OUT STD_LOGIC_VECTOR (31 DOWNTO 0)
        );
    END component;

    component mips_ram
        PORT
        (
            address		: IN STD_LOGIC_VECTOR (5 DOWNTO 0);
            clock		: IN STD_LOGIC  := '1';
            data		: IN STD_LOGIC_VECTOR (31 DOWNTO 0);
            wren		: IN STD_LOGIC ;
            q		    : OUT STD_LOGIC_VECTOR (31 DOWNTO 0)
        );
    END component;

    component mips_sign_extend
        port(
            data_in     : in std_logic_vector(15 downto 0);
            data_out    : out std_logic_vector(31 downto 0)
        );
    end component;

    component mips_pc
        port(
            bus_in 	: in std_logic_vector(31 downto 0);
            bus_out : out std_logic_vector(31 downto 0);
            clock 	: in std_logic;
            reset_n : in std_logic
        );
    end component;

    component mips_register_file 
        port(
            clock, reset, RegWrite  : in    std_logic;
            read_reg1, read_reg2    : in    std_logic_vector(4 downto 0);
            write_reg               : in    std_logic_vector(4 downto 0);
            write_data              : in    std_logic_vector(31 downto 0);
            read_data1, read_data2  : out   std_logic_vector(31 downto 0)
        );
    end component;

    component mips_control 
        port(   
            opcode              : in std_logic_vector(5 downto 0);
            funct               : in std_logic_vector(5 downto 0);
            RegDst, ALUSrc      : out std_logic;
            Jump, Jal, Jr       : out std_logic;
            Beq, Bne            : out std_logic;
            MemRead, MemWrite   : out std_logic;
            RegWrite, MemtoReg  : out std_logic;
            ALUControl          : out std_logic_vector(3 downto 0)
        );
    end component;

    component mips_alu
        port(
            ALUControl      : in std_logic_vector( 3 downto 0);
            inputA, inputB  : in std_logic_vector(31 downto 0);
            shamt           : in std_logic_vector( 4 downto 0);
            Zero            : out std_logic;
            ALU_Result      : out std_logic_vector(31 downto 0)
        );
    end component;

    component Reg_IFID is
        port(
            clock                   : in std_logic;
            IFID_PC_PLUS_FOUR_IN    : in std_logic_vector(31 downto 0);
            IFID_Instruction_IN     : in std_logic_vector(31 downto 0);
            IFID_PC_PLUS_FOUR_OUT   : out std_logic_vector(31 downto 0);
            IFID_Instruction_OUT    : out std_logic_vector(31 downto 0)
        );
    end component;

    component Reg_IDEX is
        port(
            clock                       : in std_logic;
            IDEX_PC_PLUS_FOUR_IN        : in std_logic_vector(31 downto 0);
            IDEX_MemtoReg_IN            : in std_logic;
            IDEX_RegWrite_IN            : in std_logic;
            IDEX_Jump_IN                : in std_logic;
            IDEX_Jal_IN                 : in std_logic;
            IDEX_Jr_IN                  : in std_logic;
            IDEX_BEQ_IN                 : in std_logic;
            IDEX_BNE_IN                 : in std_logic;
            IDEX_MemRead_IN             : in std_logic;
            IDEX_MemWrite_IN            : in std_logic;
            IDEX_RegDst_IN              : in std_logic_vector(4 downto 0);
            IDEX_ALUControl_IN          : in std_logic_vector(3 downto 0);
            IDEX_ALUSrc_IN              : in std_logic;
            IDEX_read_data1_IN          : in std_logic_vector(31 downto 0);
            IDEX_read_data2_IN          : in std_logic_vector(31 downto 0);
            IDEX_SignExtendImm_IN       : in std_logic_vector(31 downto 0);
            IDEX_Instruction_25_21_IN   : in std_logic_vector(4 downto 0);
            IDEX_Instruction_20_16_IN   : in std_logic_vector(4 downto 0);
            IDEX_Instruction_15_11_IN   : in std_logic_vector(4 downto 0);
            IDEX_PC_PLUS_FOUR_OUT       : out std_logic_vector(31 downto 0);
            IDEX_MemtoReg_OUT           : out std_logic;
            IDEX_RegWrite_OUT           : out std_logic;
            IDEX_Jump_OUT               : out std_logic;
            IDEX_Jal_OUT                : out std_logic;
            IDEX_Jr_OUT                 : out std_logic;         
            IDEX_BEQ_OUT                : out std_logic;
            IDEX_BNE_OUT                : out std_logic;
            IDEX_MemRead_OUT            : out std_logic;
            IDEX_MemWrite_OUT           : out std_logic;
            IDEX_RegDst_OUT             : out std_logic_vector(4 downto 0); 
            IDEX_ALUControl_OUT         : out std_logic_vector(3 downto 0); 
            IDEX_ALUSrc_OUT             : out std_logic; 
            IDEX_read_data1_OUT         : out std_logic_vector(31 downto 0); 
            IDEX_read_data2_OUT         : out std_logic_vector(31 downto 0);
            IDEX_SignExtendImm_OUT      : out std_logic_vector(31 downto 0); 
            IDEX_Instruction_25_21_OUT  : out std_logic_vector(4 downto 0);
            IDEX_Instruction_20_16_OUT  : out std_logic_vector(4 downto 0);
            IDEX_Instruction_15_11_OUT  : out std_logic_vector(4 downto 0)
        );
    end component;

    component Reg_EXMEM is
        port(
            clock                   : in std_logic;
            EXMEM_PC_PLUS_FOUR_IN   : in std_logic;
            EXMEM_MemtoReg_IN       : in std_logic;
            EXMEM_RegWrite_IN       : in std_logic;
            EXMEM_Jump_IN           : in std_logic;
            EXMEM_Jal_IN            : in std_logic;
            EXMEM_Jr_IN             : in std_logic;
            EXMEM_Branch_IN         : in std_logic;
            EXMEM_BEQ_IN            : in std_logic;
            EXMEM_BNE_IN            : in std_logic;
            EXMEM_MemRead_IN        : in std_logic;
            EXMEM_MemWrite_IN       : in std_logic;     
            EXMEM_Addr_IN           : in std_logic_vector(31 downto 0);
            EXMEM_ALUZeroBit_IN     : in std_logic;
            EXMEM_ALU_Result_IN     : in std_logic_vector(31 downto 0);
            EXMEM_read_data1_IN     : in std_logic_vector(31 downto 0);
            EXMEM_read_data2_IN     : in std_logic_vector(31 downto 0);
            EXMEM_write_reg_IN      : in std_logic_vector(4 downto 0);
            EXMEM_PC_PLUS_FOUR_OUT  : out std_logic;
            EXMEM_RegWrite_OUT      : out std_logic;
            EXMEM_MemtoReg_OUT      : out std_logic;
            EXMEM_Jump_OUT          : out std_logic;
            EXMEM_Jal_OUT           : out std_logic;
            EXMEM_Jr_OUT            : out std_logic;
            EXMEM_Branch_OUT        : out std_logic;
            EXMEM_MemRead_OUT       : out std_logic;
            EXMEM_MemWrite_OUT      : out std_logic;     
            EXMEM_Addr_OUT          : out std_logic_vector(31 downto 0);
            EXMEM_ALUZeroBit_OUT    : out std_logic;
            EXMEM_ALU_Result_OUT    : out std_logic_vector(31 downto 0);
            EXMEM_read_data1_OUT    : out std_logic_vector(31 downto 0);
            EXMEM_read_data2_OUT    : out std_logic_vector(31 downto 0);
            EXMEM_write_reg_OUT     : out std_logic_vector(4 downto 0)
        );
    end component;

    component Reg_MEMWB is
        port(
            clock                   : in std_logic;
            MEMWB_PC_PLUS_FOUR_IN   : in std_logic_vector(31 downto 0);
            MEMWB_RegWrite_IN       : in std_logic;
            MEMWB_MemtoReg_IN       : in std_logic;
            MEMWB_Jal_IN            : in std_logic;
            MEMWB_Jr_IN             : in std_logic;
            MEMWB_ReadMemData_IN    : in std_logic_vector(31 downto 0);
            MEMWB_ALU_Result_IN     : in std_logic_vector(31 downto 0);
            MEMWB_write_reg_IN      : in std_logic_vector(4 downto 0);
            MEMWB_PC_PLUS_FOUR_OUT  : out std_logic_vector(31 downto 0);
            MEMWB_RegWrite_OUT      : out std_logic;
            MEMWB_MemtoReg_OUT      : out std_logic;
            MEMWB_Jal_OUT           : out std_logic;
            MEMWB_Jr_OUT            : out std_logic;
            MEMWB_ReadMemData_OUT   : out std_logic_vector(31 downto 0);
            MEMWB_ALU_Result_OUT    : out std_logic_vector(31 downto 0);
            MEMWB_write_reg_OUT     : out std_logic_vector(4 downto 0)
        );
    end component;

-- declare signals (wires)
    signal PC_OUT_WIRE                      : std_logic_vector(31 downto 0);
    signal Instruction                      : std_logic_vector(31 downto 0);
    signal RegDst_WIRE                      : std_logic;
    signal RegDst_MUXOUT                    : std_logic_vector(4 downto 0);
    signal ALUSrc_WIRE                      : std_logic;
    signal ALUSrc_MUXOUT                    : std_logic_vector(31 downto 0);
    signal SignExtendImm                    : std_logic_vector(31 downto 0);
    signal RegWrite_WIRE                    : std_logic;
    signal read_data1_WIRE                  : std_logic_vector(31 downto 0);
    signal read_data2_WIRE                  : std_logic_vector(31 downto 0);
    signal ALU_Result_WIRE                  : std_logic_vector(31 downto 0);
    signal ALUControl_WIRE                  : std_logic_vector(3 downto 0);
    signal MemWrite_WIRE                    : std_logic;
    signal MemRead_WIRE                     : std_logic;
    signal ALUZeroBit_WIRE                  : std_logic;
    signal BEQ_WIRE                         : std_logic;
    signal BNE_WIRE                         : std_logic;
    signal MemtoReg_WIRE                    : std_logic;
    signal ReadMemData_WIRE                 : std_logic_vector(31 downto 0);
    signal Jump_WIRE                        : std_logic;
    signal Jal_WIRE                         : std_logic;
    signal Jr_WIRE                          : std_logic;
    signal IFID_PC_PLUS_FOUR_OUT_WIRE       : out std_logic_vector(31 downto 0);
    signal IFID_Instruction_OUT_WIRE        : out std_logic_vector(31 downto 0);
    signal IDEX_PC_PLUS_FOUR_OUT_WIRE       : std_logic_vector(31 downto 0);
    signal IDEX_MemtoReg_OUT_WIRE           : std_logic;
    signal IDEX_RegWrite_OUT_WIRE           : std_logic;
    signal IDEX_Jump_OUT_WIRE               : std_logic;
    signal IDEX_Jal_OUT_WIRE                : std_logic;
    signal IDEX_Jr_OUT_WIRE                 : std_logic;         
    signal IDEX_BEQ_OUT_WIRE                : std_logic;
    signal IDEX_BNE_OUT_WIRE                : std_logic;
    signal IDEX_MemRead_OUT_WIRE            : std_logic;
    signal IDEX_MemWrite_OUT_WIRE           : std_logic;
    signal IDEX_RegDst_OUT_WIRE             : std_logic_vector(4 downto 0); 
    signal IDEX_ALUControl_OUT_WIRE         : std_logic_vector(3 downto 0); 
    signal IDEX_ALUSrc_OUT_WIRE             : std_logic; 
    signal IDEX_read_data1_OUT_WIRE         : std_logic_vector(31 downto 0); 
    signal IDEX_read_data2_OUT_WIRE         : std_logic_vector(31 downto 0);
    signal IDEX_SignExtendImm_OUT_WIRE      : std_logic_vector(31 downto 0); 
    signal IDEX_Instruction_25_21_OUT_WIRE  : std_logic_vector(4 downto 0);
    signal IDEX_Instruction_20_16_OUT_WIRE  : std_logic_vector(4 downto 0);
    signal IDEX_Instruction_15_11_OUT_WIRE  : std_logic_vector(4 downto 0)
    signal IDEX_PC_PLUS_FOUR_OUT_WIRE       : std_logic_vector(31 downto 0);
    signal IDEX_MemtoReg_OUT_WIRE           : std_logic;
    signal IDEX_RegWrite_OUT_WIRE           : std_logic;
    signal IDEX_Jump_OUT_WIRE               : std_logic;
    signal IDEX_Jal_OUT_WIRE                : std_logic;
    signal IDEX_Jr_OUT_WIRE                 : std_logic;         
    signal IDEX_BEQ_OUT_WIRE                : std_logic;
    signal IDEX_BNE_OUT_WIRE                : std_logic;
    signal IDEX_MemRead_OUT_WIRE            : std_logic;
    signal IDEX_MemWrite_OUT_WIRE           : std_logic;
    signal IDEX_RegDst_OUT_WIRE             : std_logic_vector(4 downto 0); 
    signal IDEX_ALUControl_OUT_WIRE         : std_logic_vector(3 downto 0); 
    signal IDEX_ALUSrc_OUT_WIRE             : std_logic; 
    signal IDEX_read_data1_OUT_WIRE         : std_logic_vector(31 downto 0); 
    signal IDEX_read_data2_OUT_WIRE         : std_logic_vector(31 downto 0);
    signal IDEX_SignExtendImm_OUT_WIRE      : std_logic_vector(31 downto 0); 
    signal IDEX_Instruction_25_21_OUT_WIRE  : std_logic_vector(4 downto 0);
    signal IDEX_Instruction_20_16_OUT_WIRE  : std_logic_vector(4 downto 0);
    signal IDEX_Instruction_15_11_OUT_WIRE  : std_logic_vector(4 downto 0)
    signal EXMEM_PC_PLUS_FOUR_OUT_WIRE      : std_logic;
    signal EXMEM_RegWrite_OUT_WIRE          : std_logic;
    signal EXMEM_MemtoReg_OUT_WIRE          : std_logic;
    signal EXMEM_Jump_OUT_WIRE              : std_logic;
    signal EXMEM_Jal_OUT_WIRE               : std_logic;
    signal EXMEM_Jr_OUT_WIRE                : std_logic;
    signal EXMEM_Branch_OUT_WIRE            : std_logic;
    signal EXMEM_MemRead_OUT_WIRE           : std_logic;
    signal EXMEM_MemWrite_OUT_WIRE          : std_logic;     
    signal EXMEM_Addr_OUT_WIRE              : std_logic_vector(31 downto 0);
    signal EXMEM_ALUZeroBit_OUT_WIRE        : std_logic;
    signal EXMEM_ALU_Result_OUT_WIRE        : std_logic_vector(31 downto 0);
    signal EXMEM_read_data1_OUT_WIRE        : std_logic_vector(31 downto 0);
    signal EXMEM_read_data2_OUT_WIRE        : std_logic_vector(31 downto 0);
    signal EXMEM_write_reg_OUT_WIRE         : std_logic_vector(4 downto 0)
    signal MEMWB_PC_PLUS_FOUR_OUT_WIRE      : std_logic_vector(31 downto 0);
    signal MEMWB_RegWrite_OUT_WIRE          : std_logic;
    signal MEMWB_MemtoReg_OUT_WIRE          : std_logic;
    signal MEMWB_Jal_OUT_WIRE               : std_logic;
    signal MEMWB_Jr_OUT_WIRE                : std_logic;
    signal MEMWB_ReadMemData_OUT_WIRE       : std_logic_vector(31 downto 0);
    signal MEMWB_ALU_Result_OUT_WIRE        : std_logic_vector(31 downto 0);
    signal MEMWB_write_reg_OUT_WIRE         : std_logic_vector(4 downto 0);

begin
-- connect component ports and signals - port map

    PC: mips_pc port map(
        bus_in 	=> PCSrc_MUXOUT,
        bus_out => PC_OUT_WIRE,
        clock 	=> slow_clock,
        reset_n => reset
    );

    IFID: Reg_IFID port map(
        clock                   => slow_clock,
        IFID_PC_PLUS_FOUR_IN    => PC_OUT_WIRE + X"00000004",
        IFID_Instruction_IN     => PC_OUT_WIRE,
        IFID_PC_PLUS_FOUR_OUT   => IFID_PC_PLUS_FOUR_OUT_WIRE,
        IFID_Instruction_OUT    => IFID_Instruction_OUT_WIRE
    );

    REGISTER_FILE: mips_register_file port map(
        clock       => slow_clock,
        reset       => reset,
        RegWrite    => MEMWB_RegWrite_OUT_WIRE,
        read_reg1   => IFID_Instruction_OUT(25 downto 21),
        read_reg2   => IFID_Instruction_OUT(20 downto 16),
        write_reg   => write_reg_WIRE,
        write_data  => write_data_WIRE,
        read_data1  => read_data1_WIRE,
        read_data2  => read_data2_WIRE
    );

    SIGN_EXT: mips_sign_extend port map(
        data_in     => IFID_Instruction_OUT_WIRE(15 downto 0),
        data_out    => SignExtendImm
    );

    CONTROL: mips_control port map(
        opcode      => IFID_Instruction_OUT(31 downto 26),
        funct       => IFID_Instruction_OUT(5 downto 0),
        RegDst      => RegDst_WIRE,
        ALUSrc      => ALUSrc_WIRE,
        Jump        => Jump_WIRE,
        Jal         => Jal_WIRE,
        Jr          => Jr_WIRE,
        Beq         => BEQ_WIRE,
        Bne         => BNE_WIRE,
        MemRead     => MemRead_WIRE,
        MemWrite    => MemWrite_WIRE,
        RegWrite    => RegWrite_WIRE,
        MemtoReg    => MemtoReg_WIRE,
        ALUControl  => ALUControl_WIRE
    );

    IDEX: Reg_IDEX port map(
        clock                       => slow_clock,
        IDEX_PC_PLUS_FOUR_IN        => IFID_PC_PLUS_FOUR_OUT_WIRE,
        IDEX_MemtoReg_IN            => MemtoReg_WIRE,
        IDEX_RegWrite_IN            => RegWrite_WIRE,
        IDEX_Jump_OUT               => Jump_WIRE,
        IDEX_Jal_OUT                => Jal_WIRE,
        IDEX_Jr_OUT                 => Jr_WIRE,    
        IDEX_BEQ_IN                 => BEQ_WIRE,
        IDEX_BNE_IN                 => BNE_WIRE,
        IDEX_MemRead_IN             => MemRead_WIRE,
        IDEX_MemWrite_IN            => MemWrite_WIRE,
        IDEX_ALUControl_IN          => ALUControl_WIRE,
        IDEX_ALUSrc_IN              => ALUSrc_WIRE,
        IDEX_read_data1_IN          => read_data1_WIRE,
        IDEX_read_data2_IN          => read_data2_WIRE,
        IDEX_SignExtendImm_IN       => SignExtendImm,
        IDEX_Instruction_25_21_IN   => IFID_Instruction_OUT_WIRE(25 downto 21),
        IDEX_Instruction_20_16_IN   => IFID_Instruction_OUT_WIRE(20 downto 16),
        IDEX_Instruction_15_11_IN   => IFID_Instruction_OUT_WIRE(15 downto 11),
        IDEX_PC_PLUS_FOUR_OUT       => IDEX_PC_PLUS_FOUR_OUT_WIRE,
        IDEX_MemtoReg_OUT           => IDEX_MemtoReg_OUT_WIRE,
        IDEX_RegWrite_OUT           => IDEX_RegWrite_OUT_WIRE,
        IDEX_Jump_OUT               => IDEX_Jump_OUT_WIRE,
        IDEX_Jal_OUT                => IDEX_Jal_OUT_WIRE,
        IDEX_Jr_OUT                 => IDEX_Jr_OUT_WIRE,
        IDEX_BEQ_OUT                => IDEX_BEQ_OUT_WIRE,
        IDEX_BNE_OUT                => IDEX_BNE_OUT_WIRE,
        IDEX_MemRead_OUT            => IDEX_MemRead_OUT_WIRE,
        IDEX_MemWrite_OUT           => IDEX_MemWrite_OUT_WIRE,
        IDEX_RegDst_OUT             => IDEX_RegDst_OUT_WIRE,
        IDEX_ALUControl_OUT         => IDEX_ALUControl_OUT_WIRE,
        IDEX_ALUSrc_OUT             => IDEX_ALUSrc_OUT_WIRE,
        IDEX_read_data1_OUT         => IDEX_read_data1_OUT_WIRE,
        IDEX_read_data2_OUT         => IDEX_read_data2_OUT_WIRE,
        IDEX_SignExtendImm_OUT      => IDEX_SignExtendImm_OUT_WIRE,
        IDEX_Instruction_25_21_OUT  => IDEX_Instruction_25_21_OUT_WIRE,
        IDEX_Instruction_20_16_OUT  => IDEX_Instruction_20_16_OUT_WIRE,
        IDEX_Instruction_15_11_OUT  => IDEX_Instruction_15_11_OUT_WIRE
    );

    -- chain mux (0)
    with IDEX_Jump_OUT select __Addr_WIRE <=
        (IDEX_SignExtendImm_OUT_WIRE(29 downto 0) & "00") + IDEX_PC_PLUS_FOUR_OUT_WIRE when '1', -- branch address
        IDEX_PC_PLUS_FOUR_OUT_WIRE(31 downto 28) &
        IDEX_Instruction_25_21_OUT_WIRE &
        IDEX_Instruction_20_16_OUT_WIRE &
        IDEX_SignExtendImm_OUT_WIRE(15 downto 0) & "00" when others; -- [jumpaddr] (j or jal)

    -- chain mux (1)
    with IDEX_Jr_OUT_WIRE select Addr_WIRE
        __Addr_WIRE when '0',
        IDEX_read_data1_OUT_WIRE when others; -- jr address

    with IDEX_ALUSrc_OUT select ALUSrc_MUXOUT <=
        IDEX_read_data2_OUT when '0',
        IDEX_SignExtendImm_OUT when others;

    -- chain mux (0)
    with IDEX_RegDst_OUT_WIRE select RegDst_MUXOUT <=
        IDEX_Instruction_15_11_OUT_WIRE when '1',
        IDEX_Instruction_20_16_OUT_WIRE when others;

    -- chain mux (1)
    with IDEX_Jal_OUT_WIRE select write_reg_WIRE <=
        RegDst_MUXOUT when '0',
        "11111" when others;

    ALU: mips_alu port map(
        ALUControl  => IDEX_ALUControl_OUT_WIRE,
        inputA      => IDEX_read_data1_OUT_WIRE,
        inputB      => ALUSrc_MUXOUT,
        shamt       => IDEX_SignExtendImm_OUT_WIRE(10 downto 6),
        Zero        => ALUZeroBit_WIRE,
        ALU_Result  => ALU_Result_WIRE
    );
    
    EXMEM: Reg_EXMEM port map(
        clock                   => slow_clock,
        EXMEM_PC_PLUS_FOUR_IN   => IDEX_PC_PLUS_FOUR_OUT_WIRE,
        EXMEM_MemtoReg_IN       => IDEX_MemtoReg_OUT_WIRE, 
        EXMEM_RegWrite_IN       => IDEX_RegWrite_OUT_WIRE, 
        EXMEM_Jump_IN           => IDEX_Jump_OUT_WIRE, 
        EXMEM_Jal_IN            => IDEX_Jal_OUT_WIRE, 
        EXMEM_Jr_IN             => IDEX_Jr_OUT_WIRE, 
        EXMEM_Branch_IN         => ((IDEX_BEQ_OUT_WIRE = '1' and ALUZeroBit_WIRE = '1') or 
                                    (IDEX_BNE_OUT_WIRE = '1' and ALUZeroBit_WIRE = '0')),
        EXMEM_MemRead_IN        => IDEX_MemRead_OUT_WIRE, 
        EXMEM_MemWrite_IN       => IDEX_MemWrite_OUT_WIRE, 
        EXMEM_Addr_IN           => Addr_WIRE,
        EXMEM_ALUZeroBit_IN     => ALUZeroBit_WIRE,
        EXMEM_ALU_Result_IN     => ALU_Result_WIRE,
        EXMEM_read_data1_IN     => IDEX_read_data1_OUT_WIRE,
        EXMEM_read_data2_IN     => IDEX_read_data2_OUT_WIRE,
        EXMEM_write_reg_IN      => write_reg_WIRE,
        EXMEM_PC_PLUS_FOUR_OUT  => EXMEM_PC_PLUS_FOUR_OUT_WIRE,
        EXMEM_RegWrite_OUT      => EXMEM_RegWrite_OUT_WIRE,
        EXMEM_MemtoReg_OUT      => EXMEM_MemtoReg_OUT_WIRE,
        EXMEM_Jump_OUT          => EXMEM_Jump_OUT_WIRE,          
        EXMEM_Jal_OUT           => EXMEM_Jal_OUT_WIRE,  
        EXMEM_Jr_OUT            => EXMEM_Jr_OUT_WIRE,          
        EXMEM_Branch_OUT        => EXMEM_Branch_OUT_WIRE,
        EXMEM_MemRead_OUT       => EXMEM_MemRead_OUT_WIRE,
        EXMEM_MemWrite_OUT      => EXMEM_MemWrite_OUT_WIRE,
        EXMEM_Addr_OUT          => EXMEM_Addr_OUT_WIRE,
        EXMEM_ALUZeroBit_OUT    => EXMEM_ALUZeroBit_OUT_WIRE,
        EXMEM_ALU_Result_OUT    => EXMEM_ALU_Result_OUT_WIRE,
        EXMEM_read_data1_OUT    => EXMEM_read_data1_OUT_WIRE,
        EXMEM_read_data2_OUT    => EXMEM_read_data2_OUT_WIRE,
        EXMEM_write_reg_OUT     => EXMEM_write_reg_OUT_WIRE
    );

    with (EXMEM_Branch_OUT_WIRE or EXMEM_Jump_IN) select PCSrc_MUXOUT <=
        EXMEM_PC_PLUS_FOUR_OUT_WIRE when '1',
        EXMEM_Addr_OUT_WIRE when others; -- may be [offset] (bne or beq) or [jumpaddr] (j, jal, or jr)

    RAM: mips_ram port map(
        address => EXMEM_ALU_Result_OUT_WIRE(7 downto 2),
        clock   => fast_clock,
        data    => EXMEM_read_data2_OUT_WIRE,
        wren    => EXMEM_MemWrite_OUT_WIRE,
        q       => ReadMemData_WIRE
    );

    MEMWB: Reg_MEMWB port map(
        clock                   => slow_clock,
        MEMWB_PC_PLUS_FOUR_IN   => EXMEM_PC_PLUS_FOUR_OUT_WIRE,
        MEMWB_RegWrite_IN       => EXMEM_RegWrite_OUT_WIRE,
        MEMWB_MemtoReg_IN       => EXMEM_MemtoReg_OUT_WIRE,
        MEMWB_Jal_IN            => EXMEM_Jal_OUT_WIRE,
        MEMWB_Jr_IN             => EXMEM_Jr_OUT_WIRE
        MEMWB_ReadMemData_IN    => ReadMemData_WIRE,
        MEMWB_ALU_Result_IN     => EXMEM_ALU_Result_OUT_WIRE,
        MEMWB_write_reg_IN      => EXMEM_write_reg_OUT_WIRE,
        MEMWB_PC_PLUS_FOUR_OUT  => MEMWB_PC_PLUS_FOUR_OUT_WIRE,
        MEMWB_RegWrite_OUT      => MEMWB_RegWrite_OUT_WIRE,
        MEMWB_MemtoReg_OUT      => MEMWB_MemtoReg_OUT_WIRE,
        MEMWB_Jal_OUT           => MEMWB_Jal_OUT_WIRE,
        MEMWB_Jr_OUT            => MEMWB_Jr_OUT_WIRE,
        MEMWB_ReadMemData_OUT   => MEMWB_ReadMemData_OUT_WIRE,
        MEMWB_ALU_Result_OUT    => MEMWB_ALU_Result_OUT_WIRE,
        MEMWB_write_reg_OUT     => MEMWB_write_reg_OUT_WIRE
    );
    
    -- chain mux (0)
    with MEMWB_MemtoReg_OUT_WIRE select MemtoReg_MUXOUT <=
        MEMWB_ALU_Result_OUT_WIRE when '0',
        MEMWB_ReadMemData_OUT_WIRE when others;
    
    -- chain mux (1)
    with MEMWB_Jal_OUT_WIRE select write_data_WIRE
        MemtoReg_MUXOUT when '0',
        MEMWB_ReadMemData_OUT_WIRE when others; -- write return address to ra register

    ROM: mips_rom port map (
        address	=> PC_OUT_WIRE(7 downto 2),
        clock	=> fast_clock,
        q		=> Instruction
    );

-- connect top levels

    MIPS_IFID_INST                  <= IFID_PC_PLUS_FOUR_OUT_WIRE;
    MIPS_IFID_PC_PLUS_FOUR          <= IFID_Instruction_OUT_WIRE;

    MIPS_IDEX_ALUSRC                <= IDEX_ALUSrc_OUT_WIRE;
    MIPS_IDEX_REGDST                <= IDEX_RegDst_OUT_WIRE;
    MIPS_IDEX_READ_DATA1            <= IDEX_read_data1_OUT_WIRE;
    MIPS_IDEX_READ_DATA2            <= IDEX_read_data2_OUT_WIRE;
    MIPS_IDEX_SIGN_EXT_IMM          <= IDEX_SignExtendImm_OUT_WIRE;
    MIPS_IDEX_INSTR_20_16           <= IDEX_Instruction_20_16_OUT_WIRE;
    MIPS_IDEX_INSTR_15_11           <= IDEX_Instruction_15_11_OUT_WIRE;

    MIPS_EXMEM_MEMREAD              <= EXMEM_MemRead_OUT_WIRE;
    MIPS_EXMEM_MEMWRITE             <= EXMEM_MemWrite_OUT_WIRE;
    MIPS_EXMEM_BRANCH               <= EXMEM_Branch_OUT_WIRE;
    MIPS_EXMEM_ALU_ZERO_BIT         <= EXMEM_ALUZeroBit_OUT_WIRE;
    MIPS_EXMEM_ALU_RESULT           <= EXMEM_ALU_Result_OUT_WIRE;
    MIPS_EXMEM_MEMORY_WRITE_DATA    <= EXMEM_read_data2_OUT_WIRE;
    MIPS_EXMEM_WRITE_REGISTER       <= EXMEM_write_reg_OUT_WIRE;

    MIPS_MEMWB_REG_WRITE            <= MEMWB_RegWrite_OUT_WIRE;
    MIPS_MEMWB_MEMTOREG             <= MEMWB_MemtoReg_OUT_WIRE;
    MIPS_MEMWB_MEMORY_READ_DATA     <= MEMWB_ReadMemData_OUT_WIRE;
    MIPS_MEMWB_ALURESULT            <= MEMWB_ALU_Result_OUT_WIRE;
    MIPS_MEMWB_WRITE_REGISTER       <= MEMWB_write_reg_OUT_WIRE;

end arch;