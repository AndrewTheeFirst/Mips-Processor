library ieee;
use ieee.std_logic_1164.all;

entity Reg_IFID is
    port(
        clock                   : in std_logic;
        IFID_PC_PLUS_FOUR_IN    : in std_logic_vector(31 downto 0);
        IFID_Instruction_IN     : in std_logic_vector(31 downto 0);
        IFID_PC_PLUS_FOUR_OUT   : out std_logic_vector(31 downto 0);
        IFID_Instruction_OUT    : out std_logic_vector(31 downto 0)
    );
end Reg_IFID;

architecture arch of Reg_IFID is begin
    process(clock) is begin
        if (rising_edge(clock)) then
            IFID_PC_PLUS_FOUR_OUT <= IFID_PC_PLUS_FOUR_IN;
            IFID_Instruction_OUT <= IFID_Instruction_IN;
            end if;
    end process;
end arch;