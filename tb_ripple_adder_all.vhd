entity tb_ripple_adder_all is
end tb_ripple_adder_all;

architecture sim of tb_ripple_adder_all is
begin
    T4  : entity work.tb_adder_n generic map (N => 4);
    T8  : entity work.tb_adder_n generic map (N => 8);
    T16 : entity work.tb_adder_n generic map (N => 16);
    T32 : entity work.tb_adder_n generic map (N => 32);
end sim;