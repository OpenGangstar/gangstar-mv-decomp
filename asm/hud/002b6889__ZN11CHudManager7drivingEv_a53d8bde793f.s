/* _ZN11CHudManager7drivingEv
 * CHudManager::driving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61610
 * Address: 0x002b6889  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61610
 * Status: analysis listing
 */

002b6888 <_ZN11CHudManager7drivingEv>:
  2b6888:	b570      	push	{r4, r5, r6, lr}
  2b688a:	1c04      	adds	r4, r0, #0
  2b688c:	6840      	ldr	r0, [r0, #4]
  2b688e:	6803      	ldr	r3, [r0, #0]
  2b6890:	689b      	ldr	r3, [r3, #8]
  2b6892:	4798      	blx	r3
  2b6894:	1c05      	adds	r5, r0, #0
  2b6896:	6860      	ldr	r0, [r4, #4]
  2b6898:	6803      	ldr	r3, [r0, #0]
  2b689a:	685b      	ldr	r3, [r3, #4]
  2b689c:	4798      	blx	r3
  2b689e:	68e3      	ldr	r3, [r4, #12]
  2b68a0:	6aa0      	ldr	r0, [r4, #40]
  2b68a2:	2100      	movs	r1, #0
  2b68a4:	6063      	str	r3, [r4, #4]
  2b68a6:	f001 fdab 	bl	2b8400 <_ZN11AnalogStick10switchModeENS_4ModeE>
  2b68aa:	2d00      	cmp	r5, #0
  2b68ac:	d003      	beq.n	2b68b6 <_ZN11CHudManager7drivingEv+0x2e>
  2b68ae:	6860      	ldr	r0, [r4, #4]
  2b68b0:	6803      	ldr	r3, [r0, #0]
  2b68b2:	681b      	ldr	r3, [r3, #0]
  2b68b4:	4798      	blx	r3
  2b68b6:	bd70      	pop	{r4, r5, r6, pc}
