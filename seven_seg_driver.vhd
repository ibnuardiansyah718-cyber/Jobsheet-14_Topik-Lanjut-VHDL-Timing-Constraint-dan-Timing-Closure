library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library work;
use work.bcd7seg_pkg.all;

entity seven_seg_driver is
    Generic ( DIGITS      : integer := 4;
              CLK_FREQ_HZ : integer := 100_000_000;
              REFRESH_HZ  : integer := 1000 );
    Port ( clk   : in  STD_LOGIC;
           value : in  STD_LOGIC_VECTOR(4*DIGITS-1 downto 0);
           seg   : out STD_LOGIC_VECTOR(6 downto 0);
           dp    : out STD_LOGIC;
           an    : out STD_LOGIC_VECTOR(DIGITS-1 downto 0) );
end seven_seg_driver;

architecture Behavioral of seven_seg_driver is
    constant TICK_MAX : integer := CLK_FREQ_HZ / REFRESH_HZ - 1;
    signal tick_cnt   : integer range 0 to TICK_MAX := 0;
    signal sel        : integer range 0 to DIGITS-1 := 0;
    signal cur_digit  : STD_LOGIC_VECTOR(3 downto 0);
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if tick_cnt = TICK_MAX then
                tick_cnt <= 0;
                if sel = DIGITS-1 then
                    sel <= 0;
                else
                    sel <= sel + 1;
                end if;
            else
                tick_cnt <= tick_cnt + 1;
            end if;
        end if;
    end process;

    process(sel, value)
    begin
        an        <= (others => '1');
        cur_digit <= (others => '0');
        for i in 0 to DIGITS-1 loop
            if sel = i then
                an(i)     <= '0';
                cur_digit <= value(4*i+3 downto 4*i);
            end if;
        end loop;
    end process;

    seg <= bcd_to_seg(cur_digit);
    dp  <= '1';
end Behavioral;