library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity marcherati is
    generic (
        MAX_COUNT : integer := 50000000
    );
    port (
        clk           : in  std_logic;
        reset         : in  std_logic;
        LEFT_TURN_A   : in  std_logic;
        HAZARD_B      : in  std_logic;
        RIGHT_TURN_C  : in  std_logic;
        RIGHT_OUT     : out std_logic_vector(0 to 3);
        LEFT_OUT      : out std_logic_vector(0 to 3);
        BACKUP_LIGHTS : out std_logic_vector(4 to 5)
    );
end entity marcherati;

architecture behavior of marcherati is

    signal LEFT_REG  : std_logic_vector(0 to 3) := "0000";
    signal RIGHT_REG : std_logic_vector(0 to 3) := "0000";
    signal state     : integer range 0 to 4 := 0;
    signal counter   : integer range 0 to MAX_COUNT := 0;
    signal keep_mode : integer range 0 to 3 := 0;

begin

    process(clk, reset)
    begin
        if reset = '0' then
            LEFT_REG  <= "0000";
            RIGHT_REG <= "0000";
            state     <= 0;
            counter   <= 0;
            keep_mode <= 0;
        elsif rising_edge(clk) then
            if counter < MAX_COUNT then
                counter <= counter + 1;
            else
                counter <= 0;

                if (HAZARD_B = '1') or (keep_mode = 3) then
                    keep_mode <= 3;
                    case state is
                        when 0 =>
                            RIGHT_REG <= "1111";
                            LEFT_REG  <= "1111";
                            state     <= 1;
                        when 1 =>
                            RIGHT_REG <= "0000";
                            LEFT_REG  <= "0000";
                            state     <= 2;
                        when 2 =>
                            RIGHT_REG <= "1111";
                            LEFT_REG  <= "1111";
                            state     <= 3;
                        when 3 =>
                            RIGHT_REG <= "0000";
                            LEFT_REG  <= "0000";
                            state     <= 4;
                        when 4 =>
                            RIGHT_REG <= "1111";
                            LEFT_REG  <= "1111";
                            state     <= 0;
                            keep_mode <= 0;
                        when others =>
                            state <= 0;
                    end case;

                elsif (LEFT_TURN_A = '1' and HAZARD_B = '0' and RIGHT_TURN_C = '0') or (keep_mode = 1) then
                    keep_mode <= 1;
                    case state is
                        when 0 =>
                            LEFT_REG <= "1000";
                            state    <= 1;
                        when 1 =>
                            LEFT_REG <= "1100";
                            state    <= 2;
                        when 2 =>
                            LEFT_REG <= "1110";
                            state    <= 3;
                        when 3 =>
                            LEFT_REG <= "1111";
                            state    <= 4;
                        when 4 =>
                            LEFT_REG  <= "0000";
                            state     <= 0;
                            keep_mode <= 0;
                        when others =>
                            state <= 0;
                    end case;

                elsif (LEFT_TURN_A = '0' and HAZARD_B = '0' and RIGHT_TURN_C = '1') or (keep_mode = 2) then
                    keep_mode <= 2;
                    case state is
                        when 0 =>
                            RIGHT_REG <= "0001";
                            state     <= 1;
                        when 1 =>
                            RIGHT_REG <= "0011";
                            state     <= 2;
                        when 2 =>
                            RIGHT_REG <= "0111";
                            state     <= 3;
                        when 3 =>
                            RIGHT_REG <= "1111";
                            state     <= 4;
                        when 4 =>
                            RIGHT_REG <= "0000";
                            state     <= 0;
                            keep_mode <= 0;
                        when others =>
                            state <= 0;
                    end case;

                else
                    LEFT_REG  <= "0000";
                    RIGHT_REG <= "0000";
                    state     <= 0;
                    keep_mode <= 0;
                end if;
            end if;
        end if;
    end process;

    LEFT_OUT      <= LEFT_REG;
    RIGHT_OUT     <= RIGHT_REG;
    BACKUP_LIGHTS <= (others => '0');

end behavior;