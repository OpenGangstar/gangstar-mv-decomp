/* _ZN4Boat4initEv
 * Boat::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66669
 * Address: 0x00336449  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66669
 * Status: analysis listing
 */

00336448 <_ZN4Boat4initEv>:
  336448:	b510      	push	{r4, lr}
  33644a:	1c04      	adds	r4, r0, #0
  33644c:	f018 f9ea 	bl	34e824 <_ZN7Vehicle4initEv>
  336450:	4b01      	ldr	r3, [pc, #4]	(336458 <_ZN4Boat4initEv+0x10>)
  336452:	2201      	movs	r2, #1
  336454:	54e2      	strb	r2, [r4, r3]
  336456:	bd10      	pop	{r4, pc}
  336458:	00000125 	.word	0x00000125
