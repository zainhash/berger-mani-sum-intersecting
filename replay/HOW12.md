# Run twelve exact replays on run11t

Extract the full overlay first. Before HOW10.md run bash r12/imports.sh from the calculation root. In particular this compiles r9u/plus.cc to r9u/plus.dylib and r9four/fast.cpp to r9four/libfast.dylib. Some modules load search libraries at import time even in exact replay mode. This overlay restores the sources omitted from earlier packages for degree seven profiles 413 and 412. No optimization is needed to verify the supplied prices.

Keep assertions enabled and use the same single-thread environment as HOW10.md. Commands assume macOS and the overlay root. Use python3 -B progress12.py to check the cumulative inventory. Read the corresponding argument.md for individual checks.

For degree nine 422 run bash r12/replay.sh w3bj.

For degree nine 432 run bash r12/replay.sh w3bm.

For degree nine 611 run bash r12/replay.sh w4n.

For degree nine 442 run bash r12/replay.sh w3bl.

For degree nine 621 run bash r12/replay.sh w4m.

For degree nine 542 run bash r12/replay.sh w3bt.

For degree nine 712 run bash r12/replay.sh r12c712.

For degree nine 512 run bash r12/replay.sh w3cb.

For degree nine 634 run bash r12/replay.sh w4k.

For degree nine 522 run bash r12/replay.sh w3cd.

For degree nine 715 run bash r12/replay.sh w2n715.

For degree nine 523 run bash r12/replay.sh w3ce.

For degree nine 804 run bash r12/replay.sh w2n804.

For degree nine 812 run bash r12/replay.sh w2n812.

For degree nine 624 run bash r12/replay.sh w4u.

For degree nine 724 run bash r12/replay.sh r12c724.

For degree nine 614 run bash r12/replay.sh w3ch.

For degree nine 613 run bash r12/replay.sh w3cg.

For degree nine 622 run bash r12/replay.sh w4w.

For degree nine 814 run bash r12/replay.sh w2n814.

For degree nine 633 run bash r12/replay.sh w4odd.

For degree nine 714 run bash r12/replay.sh w3seven714.

For degree nine 713 run bash r12/replay.sh w4y.

For degree nine 612 run bash r12/replay.sh w4pp612.

For degree nine 623 run bash r12/replay.sh w3ci.

For profile 622 also run bash r12/confirm622.sh on the saved log. The recovery of an outer shell error is described in r12/incident622.md. Run python3 -B r12/table.py to verify the supplied index against all archived logs. This aggregates the records and does not replace the exact comparisons. Preserve stderr for w2n804, w2n812 and w2n814 as it contains individual branch results.

To check imports from an isolated subset of the archived inputs, run python3 -B r12/fresh.py 12m from the overlay root with the archives in the parent directory. Then enter r12/test12m and run bash ../testimports.sh followed by python3 -B -m r10.cover12. This tests dependency resolution and the degree-seven (4,1,2) coverage check only. The full replay uses the complete extraction in the parent calculation directory. Historical optimizer notes refer to search programs outside the verification path. Use only the numbered replay guides and final proof sections for reproducing the certificates.

Use the final inventory in r12/checked. Partial work documented in r12/partials.md is excluded.

Run PYTHONPATH=. python3 -B r12/census.py and compare the inventory to r12/coverage.csv. To check this directly from archives in the parent directory run python3 -B r12/rebuild_inventory.py 12m in a fresh working copy. The script creates a new subdirectory. Use the 4d version of REPLAY.md and the 4e-addendum version of ADDENDUM.md.

The full inventory must pass PYTHONPATH=. python3 -B r12/census.py --complete. This confirms the index set. Replay the individual exact checks according to the guides.
