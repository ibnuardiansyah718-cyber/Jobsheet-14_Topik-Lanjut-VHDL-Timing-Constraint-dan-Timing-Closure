library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
library work;
use work.bcd7seg_pkg.all;

entity tb_seg_to_bcd is
end tb_seg_to_bcd;

architecture sim of tb_seg_to_bcd is
    signal digit : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal seg   : STD_LOGIC_VECTOR(6 downto 0);
    signal back  : STD_LOGIC_VECTOR(3 downto 0);
begin
    seg  <= bcd_to_seg(digit);
    back <= seg_to_bcd(seg);

    process
        variable errors : integer := 0;
    begin
        for d in 0 to 9 loop
            digit <= std_logic_vector(to_unsigned(d, 4));
            wait for 10 ns;
            if back /= digit then
                errors := errors + 1;
            end if;
            assert back = digit
                report "seg_to_bcd gagal untuk digit " & integer'image(d)
                severity error;
        end loop;

        report "Uji seg_to_bcd selesai, jumlah error = " & integer'image(errors)
            severity note;
        wait;
    end process;
end sim;