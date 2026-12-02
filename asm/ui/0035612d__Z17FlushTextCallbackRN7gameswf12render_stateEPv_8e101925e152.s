/* _Z17FlushTextCallbackRN7gameswf12render_stateEPv
 * FlushTextCallback(gameswf::render_state&, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64410
 * Address: 0x0035612d  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:FlushTextCallback
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64410
 * Status: analysis listing
 */

0035612c <_Z17FlushTextCallbackRN7gameswf12render_stateEPv>:
  35612c:	b510      	push	{r4, lr}
  35612e:	1c08      	adds	r0, r1, #0
  356130:	f037 f852 	bl	38d1d8 <_ZN7gameswf4root19flush_buffered_textEv>
  356134:	bd10      	pop	{r4, pc}
