library ieee;
use ieee.std_logic_1164.all;

entity Reg_EXMEM is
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
end Reg_EXMEM;

architecture arch of Reg_EXMEM is begin
    process(clock) is begin
        if (rising_edge(clock)) then
            EXMEM_PC_PLUS_FOUR_OUT  <= EXMEM_PC_PLUS_FOUR_IN;
            EXMEM_RegWrite_OUT      <= EXMEM_RegWrite_IN;
            EXMEM_MemtoReg_OUT      <= EXMEM_MemtoReg_IN;
            EXMEM_Jump_OUT          <= EXMEM_Jump_IN;
            EXMEM_Jal_OUT           <= EXMEM_Jal_IN;
            EXMEM_Jr_OUT            <= EXMEM_Jr_IN;
            EXMEM_Branch_OUT        <= EXMEM_Branch_IN;
            EXMEM_MemRead_OUT       <= EXMEM_MemRead_IN;
            EXMEM_MemWrite_OUT      <= EXMEM_MemWrite_IN;
            EXMEM_Addr_OUT          <= EXMEM_Addr_IN;
            EXMEM_ALUZeroBit_OUT    <= EXMEM_ALUZeroBit_IN;
            EXMEM_ALU_Result_OUT    <= EXMEM_ALU_Result_IN;
            EXMEM_read_data1_OUT    <= EXMEM_read_data1_IN;
            EXMEM_read_data2_OUT    <= EXMEM_read_data2_IN;
            EXMEM_write_reg_OUT     <= EXMEM_write_reg_IN;
        end if;
    end process;
end arch;