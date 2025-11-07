library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity BlinkSequence is
    Port (
        clk : in  STD_LOGIC;               -- Clock input
        led : out STD_LOGIC_VECTOR (3 downto 0)  -- LEDs output
    );
end BlinkSequence;

architecture Behavioral of BlinkSequence is
    signal counter : unsigned(23 downto 0) := (others => '0');  -- Delay counter
    signal state   : unsigned(1 downto 0) := (others => '0');   -- LED sequence state
begin

    process(clk)
    begin
        if rising_edge(clk) then
            counter <= counter + 1;

            -- Change state every overflow (slow down the sequence)
            if counter = 0 then
                state <= state + 1;
            end if;
        end if;
    end process;

    -- LED pattern depending on the state
    with state select
        led <= "0001" when "00",
               "0010" when "01",
               "0100" when "10",
               "1000" when "11",
               "0000" when others;

end Behavioral;
