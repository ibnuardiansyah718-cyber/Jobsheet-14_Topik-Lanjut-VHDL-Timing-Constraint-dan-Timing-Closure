library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity js14_top is
    Port ( clk  : in  STD_LOGIC;
           btnU : in  STD_LOGIC;
           btnD : in  STD_LOGIC;
           btnC : in  STD_LOGIC;
           seg  : out STD_LOGIC_VECTOR(6 downto 0);
           dp   : out STD_LOGIC;
           an   : out STD_LOGIC_VECTOR(3 downto 0) );
end js14_top;

architecture Structural of js14_top is
    signal u_db, d_db, c_db : STD_LOGIC;
    signal u_pulse, d_pulse : STD_LOGIC;
    signal value            : STD_LOGIC_VECTOR(15 downto 0);
begin
    DB_U : entity work.debounce port map (clk => clk, btn_in => btnU, btn_out => u_db);
    DB_D : entity work.debounce port map (clk => clk, btn_in => btnD, btn_out => d_db);
    DB_C : entity work.debounce port map (clk => clk, btn_in => btnC, btn_out => c_db);

    ED_U : entity work.edge_detect port map (clk => clk, sig_in => u_db, pulse => u_pulse);
    ED_D : entity work.edge_detect port map (clk => clk, sig_in => d_db, pulse => d_pulse);

    CNT  : entity work.updown_counter
        port map (clk => clk, inc => u_pulse, dec => d_pulse, clr => c_db, count => value);

    SSD  : entity work.seven_seg_driver
        generic map (DIGITS => 4)
        port map (clk => clk, value => value, seg => seg, dp => dp, an => an);
end Structural;