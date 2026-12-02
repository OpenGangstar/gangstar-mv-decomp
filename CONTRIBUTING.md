
# Contributing

Use a branch and open a pull request against `main`. Include the exact
build output for the affected symbols. Keep code changes small and flag
experimental compiler settings in the pull request.

1. Run `python -m tools configure` with the supported retail library.
2. Use the symbol and file inventories to identify your target. Record
   the evidence for its source ownership before assigning it to a unit.
3. Add readable C or C++ source and configure the unit in
   `config/android-arm.json`. Add an objdiff unit entry for its generated
   objects.
4. Run `python -m tools record` with the retail file to rebuild,
   verify and regenerate `config/android-arm-evidence.json`. Review
   changes to the evidence with the source. A mismatch is a failed build.
5. Run `python -m tools build`, inspect objdiff and run
   `python -m unittest discover -s tests -v` and
   `python -m tools.check_repository`.

Keep retail binaries, assets, object files and downloaded tools local.
Commit the game-only annotated assembly listings together with
asm/functions.tsv. Optional library and unresolved listings remain local. Match credit requires compiler-produced bytes
verified against the pinned retail image. Report near matches without
marking them matched.
