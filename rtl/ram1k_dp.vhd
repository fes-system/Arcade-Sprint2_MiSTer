-- SPDX-License-Identifier: GPL-3.0-or-later
-- FES: infer Sprint's 1 KiB CPU/video RAM without the Cyclone-specific IP.
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ram1k_dp is
    port (
        address_a, address_b : in std_logic_vector(9 downto 0);
        -- FES: gate both read stages and writes together.
        clock, ce6           : in std_logic;
        data_a, data_b       : in std_logic_vector(7 downto 0);
        wren_a, wren_b       : in std_logic;
        q_a, q_b             : out std_logic_vector(7 downto 0) := (others => '0')
    );
end entity;

architecture rtl of ram1k_dp is
    type ram_t is array (0 to 1023) of std_logic_vector(7 downto 0);
    signal ram : ram_t := (others => (others => '0'));
    signal read_a, read_b : std_logic_vector(7 downto 0) := (others => '0');
begin
    -- A write returns its new byte on that port. Sprint ties wren_b low.
    -- The original IP leaves mixed-port collisions unspecified.
    process (clock, ce6)
        variable a, b : natural range 0 to 1023;
    begin
        if rising_edge(clock) and ce6 = '1' then
            a := to_integer(unsigned(address_a));
            b := to_integer(unsigned(address_b));
            if wren_a = '1' then
                ram(a) <= data_a;
                read_a <= data_a;
            else
                read_a <= ram(a);
            end if;
            if wren_b = '1' then
                ram(b) <= data_b;
                read_b <= data_b;
            else
                read_b <= ram(b);
            end if;

            -- Both ports have an output register after the synchronous read.
            q_a <= read_a;
            q_b <= read_b;
        end if;
    end process;
end architecture;
