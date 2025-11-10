library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity marcherati_tb is
-- Testbench has no ports
end entity marcherati_tb;

architecture behavior of marcherati_tb is

    -- Component Declaration for the Unit Under Test (UUT)
    component marcherati
        generic (
            MAX_COUNT : integer := 50000000
        );
        port(
            clk           : in  std_logic;
            reset         : in  std_logic;
            LEFT_TURN_A   : in  std_logic;
            HAZARD_B      : in  std_logic;
            RIGHT_TURN_C  : in  std_logic;
            RIGHT_OUT     : out std_logic_vector(0 to 3);
            LEFT_OUT      : out std_logic_vector(0 to 3);
            BACKUP_LIGHTS : out std_logic_vector(4 to 5)
        );
    end component;

    -- Inputs
    signal clk          : std_logic := '0';
    signal reset        : std_logic := '0';
    signal LEFT_TURN_A  : std_logic := '0';
    signal HAZARD_B     : std_logic := '0';
    signal RIGHT_TURN_C : std_logic := '0';

    -- Outputs
    signal RIGHT_OUT     : std_logic_vector(0 to 3);
    signal LEFT_OUT      : std_logic_vector(0 to 3);
    signal BACKUP_LIGHTS : std_logic_vector(4 to 5);

    -- Clock period definitions
    constant clk_period : time := 20 ns; -- 50 MHz

    -- Simulation scaling
    -- Set to a small number to speed up simulation.
    -- Real hardware uses 50,000,000. Here we use 4 (count 0 to 4 = 5 cycles)
    constant SIM_MAX_COUNT : integer := 4;

begin

    -- Instantiate the Unit Under Test (UUT)
    uut: marcherati generic map (
        MAX_COUNT => SIM_MAX_COUNT
    )
    port map (
        clk           => clk,
        reset         => reset,
        LEFT_TURN_A   => LEFT_TURN_A,
        HAZARD_B      => HAZARD_B,
        RIGHT_TURN_C  => RIGHT_TURN_C,
        RIGHT_OUT     => RIGHT_OUT,
        LEFT_OUT      => LEFT_OUT,
        BACKUP_LIGHTS => BACKUP_LIGHTS
    );

    -- Clock process definitions
    clk_process :process
    begin
        clk <= '0';
        wait for clk_period/2;
        clk <= '1';
        wait for clk_period/2;
    end process;

    -- Stimulus process
    stim_proc: process
    begin
        -- hold reset state for 100 ns.
        reset <= '0';
        wait for 100 ns;
        reset <= '1';
        wait for clk_period * 10;

        -- 1. Test RIGHT Turn
        -- Activate right turn and hold it just long enough to start the sequence
        RIGHT_TURN_C <= '1';
        wait for clk_period * 10;
        -- Deactivate early to test "Lock-in" feature (should complete the cycle)
        RIGHT_TURN_C <= '0';
        -- Wait enough time for full 5-state cycle to complete (5 states * ~5 cycles each = ~25 cycles)
        wait for clk_period * 30;

        -- 2. Test LEFT Turn
        LEFT_TURN_A <= '1';
        wait for clk_period * 40; -- Hold it longer this time
        LEFT_TURN_A <= '0';
        wait for clk_period * 20;

        -- 3. Test HAZARD
        HAZARD_B <= '1';
        wait for clk_period * 50; -- Let it run for roughly two full cycles
        HAZARD_B <= '0';
        wait for clk_period * 30;

        -- 4. Test Priority (Hazard overrides Left)
        LEFT_TURN_A <= '1';
        wait for clk_period * 15; -- Let left turn run a bit
        HAZARD_B <= '1';          -- Turn on hazards mid-turn
        wait for clk_period * 30;
        HAZARD_B <= '0';
        LEFT_TURN_A <= '0';
        wait for clk_period * 30;

        -- End simulation
        assert false report "End of Simulation" severity failure;
    end process;

end behavior;