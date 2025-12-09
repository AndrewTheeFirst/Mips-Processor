library ieee;
use ieee.std_logic_1164.all;

entity Reg_MEMWB is
    port(
        clock                   : in std_logic;
        MEMWB_RegWrite_IN       : in std_logic;
        MEMWB_MemtoReg_IN       : in std_logic;
        MEMWB_ReadMemData_IN    : in std_logic_vector(31 downto 0);
        MEMWB_read_data2_IN     : in std_logic_vector(31 downto 0);
        MEMWB_write_reg_IN      : in std_logic_vector(4 downto 0);
        MEMWB_RegWrite_OUT      : out std_logic;
        MEMWB_MemtoReg_OUT      : out std_logic;
        MEMWB_ReadMemData_OUT   : out std_logic_vector(31 downto 0);
        MEMWB_read_data2_OUT    : out std_logic_vector(31 downto 0);
        MEMWB_write_reg_OUT     : out std_logic_vector(4 downto 0)
    );
end Reg_MEMWB;

architecture arch of Reg_MEMWB is begin
    process(clock) is begin
        if (rising_edge(clock)) then
            MEMWB_ReadMemData_OUT <= MEMWB_ReadMemData_IN;
            MEMWB_read_data2_OUT <= MEMWB_read_data2_IN;
            MEMWB_write_reg_OUT <= MEMWB_write_reg_IN;
            MEMWB_RegWrite_OUT <= MEMWB_RegWrite_IN;
            MEMWB_MemtoReg_OUT <= MEMWB_MemtoReg_IN;    
        end if;
    end process;
end arch;