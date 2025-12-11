library ieee;
use ieee.std_logic_1164.all;

entity Reg_IDEX is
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
end Reg_IDEX;

architecture arch of Reg_IDEX is begin
    process(clock) is begin
        if (rising_edge(clock)) then
            IDEX_PC_PLUS_FOUR_OUT       <= IDEX_PC_PLUS_FOUR_IN;
            IDEX_MemtoReg_OUT           <= IDEX_MemtoReg_IN;
            IDEX_RegWrite_OUT           <= IDEX_RegWrite_IN;
            IDEX_Jump_OUT               <= IDEX_Jump_IN;
            IDEX_Jal_OUT                <= IDEX_Jal_IN;
            IDEX_Jr_OUT                 <= IDEX_Jr_IN;
            IDEX_BEQ_OUT                <= IDEX_BEQ_IN;
            IDEX_BNE_OUT                <= IDEX_BNE_IN;
            IDEX_MemRead_OUT            <= IDEX_MemRead_IN;
            IDEX_MemWrite_OUT           <= IDEX_MemWrite_IN;
            IDEX_RegDst_OUT             <= IDEX_RegDst_IN;
            IDEX_ALUControl_OUT         <= IDEX_ALUControl_IN;
            IDEX_ALUSrc_OUT             <= IDEX_ALUSrc_IN;
            IDEX_read_data1_OUT         <= IDEX_read_data1_IN;
            IDEX_read_data2_OUT         <= IDEX_read_data2_IN;
            IDEX_SignExtendImm_OUT      <= IDEX_SignExtendImm_IN;
            IDEX_Instruction_25_21_OUT  <= IDEX_Instruction_25_21_IN;
            IDEX_Instruction_20_16_OUT  <= IDEX_Instruction_20_16_IN;
            IDEX_Instruction_15_11_OUT  <= IDEX_Instruction_15_11_IN;
        end if;
    end process;
end arch;