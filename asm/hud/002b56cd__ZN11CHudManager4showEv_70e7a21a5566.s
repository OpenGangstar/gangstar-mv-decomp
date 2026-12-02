/* _ZN11CHudManager4showEv
 * CHudManager::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65361
 * Address: 0x002b56cd  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65361
 * Status: analysis listing
 */

002b56cc <_ZN11CHudManager4showEv>:
  2b56cc:	b510      	push	{r4, lr}
  2b56ce:	1c04      	adds	r4, r0, #0
  2b56d0:	6840      	ldr	r0, [r0, #4]
  2b56d2:	6803      	ldr	r3, [r0, #0]
  2b56d4:	681b      	ldr	r3, [r3, #0]
  2b56d6:	4798      	blx	r3
  2b56d8:	23a0      	movs	r3, #160
  2b56da:	58e1      	ldr	r1, [r4, r3]
  2b56dc:	2279      	movs	r2, #121
  2b56de:	2300      	movs	r3, #0
  2b56e0:	548b      	strb	r3, [r1, r2]
  2b56e2:	21a4      	movs	r1, #164
  2b56e4:	5861      	ldr	r1, [r4, r1]
  2b56e6:	548b      	strb	r3, [r1, r2]
  2b56e8:	21a8      	movs	r1, #168
  2b56ea:	5861      	ldr	r1, [r4, r1]
  2b56ec:	548b      	strb	r3, [r1, r2]
  2b56ee:	22e9      	movs	r2, #233
  2b56f0:	54a3      	strb	r3, [r4, r2]
  2b56f2:	bd10      	pop	{r4, pc}
