#!/bin/bash
set -e

MODULE_NAME="$(basename "$PWD")"

cat > "tests/test_${MODULE_NAME}_hidden.py" << EOF
import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge

@cocotb.test()
async def test_sanity(dut):
    """Sanity test"""
    clock = Clock(dut.clk, 10, units="ns")
    cocotb.start_soon(clock.start())

    await RisingEdge(dut.clk)

# ✅ CRITICAL: Pytest wrapper function
def test_${MODULE_NAME}_hidden_runner():
    import os
    from pathlib import Path
    from cocotb_tools.runner import get_runner

    sim = os.getenv("SIM", "icarus")
    proj_path = Path(__file__).resolve().parent.parent

    sources = [proj_path / "sources/${MODULE_NAME}.sv"]  # Note: sources/ not rtl/

    runner = get_runner(sim)
    runner.build(
        sources=sources,
        hdl_toplevel="${MODULE_NAME}",
        always=True,
    )
    runner.test(
        hdl_toplevel="${MODULE_NAME}",
        test_module="test_${MODULE_NAME}_hidden"
    )
EOF
