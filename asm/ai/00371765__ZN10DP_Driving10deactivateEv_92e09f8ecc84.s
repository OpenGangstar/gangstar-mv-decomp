/* _ZN10DP_Driving10deactivateEv
 * DP_Driving::deactivate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52957
 * Address: 0x00371765  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:DP_Driving; source-marker subsystem differs:core
 * Source file candidate: DebugConsole.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52957
 * Status: analysis listing
 */

00371764 <_ZN10DP_Driving10deactivateEv>:
  371764:	b510      	push	{r4, lr}
  371766:	2300      	movs	r3, #0
  371768:	60c3      	str	r3, [r0, #12]
  37176a:	f001 fa19 	bl	372ba0 <_ZN12DebugProfile10deactivateEv>
  37176e:	bd10      	pop	{r4, pc}
