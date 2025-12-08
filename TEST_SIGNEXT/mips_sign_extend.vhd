library ieee;
use ieee.std_logic_1164.all;

entity mips_sign_extend is
    port(
        data_in : in std_logic_vector(15 downto 0);
        data_out : out std_logic_vector(31 downto 0)
    );
end mips_sign_extend;

architecture arch of mips_sign_extend is
begin
    with data_in(15) select data_out <=
        X"0000" & data_in when '0',
        X"FFFF" & data_in when others;
end arch;