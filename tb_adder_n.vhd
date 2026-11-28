library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_adder_n is
    Generic ( N : integer := 8 );
end tb_adder_n;

architecture sim of tb_adder_n is
    signal a, b : STD_LOGIC_VECTOR(N-1 downto 0) := (others => '0');
    signal cin  : STD_LOGIC := '0';
    signal sum  : STD_LOGIC_VECTOR(N-1 downto 0);
    signal cout : STD_LOGIC;
begin
    DUT: entity work.ripple_adder_n
        generic map (N => N)
        port map (a => a, b => b, cin => cin, sum => sum, cout => cout);

    stim: process
        variable va, vb   : unsigned(N-1 downto 0);
        variable expected : unsigned(N downto 0);
        variable errors   : integer := 0;
        variable rnd      : unsigned(31 downto 0) := x"ACE1ACE1";

        procedure check(ia, ib : unsigned(N-1 downto 0); ic : STD_LOGIC) is
        begin
            a   <= std_logic_vector(ia);
            b   <= std_logic_vector(ib);
            cin <= ic;
            wait for 10 ns;
            expected := resize(ia, N+1) + resize(ib, N+1);
            if ic = '1' then
                expected := expected + 1;
            end if;
            if unsigned(cout & sum) /= expected then
                errors := errors + 1;
            end if;
            assert unsigned(cout & sum) = expected
                report "N=" & integer'image(N) & ": penjumlahan SALAH"
                severity error;
        end procedure;
    begin
        -- kasus sudut
        check(to_unsigned(0, N), to_unsigned(0, N), '0');
        check(to_unsigned(0, N), to_unsigned(0, N), '1');
        check(not to_unsigned(0, N), to_unsigned(1, N), '0');   -- semua '1' + 1 -> carry out
        check(not to_unsigned(0, N), not to_unsigned(0, N), '1');

        -- 256 pasangan pseudo-acak, masing-masing dengan cin = 0 dan 1
        for k in 0 to 255 loop
            -- xorshift32 untuk a
            rnd := rnd xor shift_left(rnd, 13);
            rnd := rnd xor shift_right(rnd, 17);
            rnd := rnd xor shift_left(rnd, 5);
            va  := resize(rnd, N);

            -- xorshift32 untuk b
            rnd := rnd xor shift_left(rnd, 13);
            rnd := rnd xor shift_right(rnd, 17);
            rnd := rnd xor shift_left(rnd, 5);
            vb  := resize(rnd, N);

            check(va, vb, '0');
            check(va, vb, '1');
        end loop;

        report "Uji ripple_adder_n N=" & integer'image(N) &
               " selesai, jumlah error = " & integer'image(errors) severity note;
        wait;
    end process;
end sim;