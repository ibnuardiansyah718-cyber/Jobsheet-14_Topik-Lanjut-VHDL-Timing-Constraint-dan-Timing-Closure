library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library work;
use work.bcd7seg_pkg.all;

entity tb_seven_seg_driver is
end tb_seven_seg_driver;

architecture sim of tb_seven_seg_driver is
    signal clk   : STD_LOGIC := '0';
    signal value : STD_LOGIC_VECTOR(15 downto 0) := x"1234";
    signal seg   : STD_LOGIC_VECTOR(6 downto 0);
    signal dp    : STD_LOGIC;
    signal an    : STD_LOGIC_VECTOR(3 downto 0);
begin
    clk <= not clk after 5 ns;

    DUT: entity work.seven_seg_driver
        generic map (DIGITS => 4, CLK_FREQ_HZ => 1000, REFRESH_HZ => 100)
        port map (clk => clk, value => value, seg => seg, dp => dp, an => an);

    check: process
        variable expected : STD_LOGIC_VECTOR(6 downto 0);
        variable seen     : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    begin
        for k in 1 to 200 loop
            wait until rising_edge(clk);
            wait for 1 ns;
            if    an = "1110" then expected := bcd_to_seg(value(3 downto 0));   seen(0) := '1';
            elsif an = "1101" then expected := bcd_to_seg(value(7 downto 4));   seen(1) := '1';
            elsif an = "1011" then expected := bcd_to_seg(value(11 downto 8));  seen(2) := '1';
            elsif an = "0111" then expected := bcd_to_seg(value(15 downto 12)); seen(3) := '1';
            else
                expected := (others => 'X');
                assert false report "Pola anoda tidak valid" severity error;
            end if;
            assert seg = expected report "Pola segmen tidak sesuai bcd_to_seg" severity error;
        end loop;
        assert seen = "1111" report "Tidak semua digit pernah tampil" severity error;
        report "Uji seven_seg_driver selesai." severity note;
        wait;
    end process;
end sim;