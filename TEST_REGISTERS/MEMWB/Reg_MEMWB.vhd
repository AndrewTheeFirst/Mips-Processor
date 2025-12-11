library ieee;
use ieee.std_logic_1164.all;

entity Reg_MEMWB is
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
end Reg_MEMWB;

architecture arch of Reg_MEMWB is begin
    process(clock) is begin
        if (rising_edge(clock)) then
            MEMWB_PC_PLUS_FOUR_OUT  <= MEMWB_PC_PLUS_FOUR_IN;
            MEMWB_RegWrite_OUT      <= MEMWB_RegWrite_IN;
            MEMWB_MemtoReg_OUT      <= MEMWB_MemtoReg_IN;
            MEMWB_Jal_OUT           <= MEMWB_Jal_IN;
            MEMWB_Jr_OUT            <= MEMWB_Jr_IN;
            MEMWB_ReadMemData_OUT   <= MEMWB_ReadMemData_IN;
            MEMWB_ALU_Result_OUT    <= MEMWB_ALU_Result_IN;
            MEMWB_write_reg_OUT     <= MEMWB_write_reg_IN;
        end if;
    end process;
end arch;