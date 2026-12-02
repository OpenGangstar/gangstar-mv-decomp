/* _ZN11CHudManager6flyingEv
 * CHudManager::flying()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51884
 * Address: 0x002b6859  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51884
 * Status: analysis listing
 */

002b6858 <_ZN11CHudManager6flyingEv>:
  2b6858:	b570      	push	{r4, r5, r6, lr}
  2b685a:	1c04      	adds	r4, r0, #0
  2b685c:	6840      	ldr	r0, [r0, #4]
  2b685e:	6803      	ldr	r3, [r0, #0]
  2b6860:	689b      	ldr	r3, [r3, #8]
  2b6862:	4798      	blx	r3
  2b6864:	1c05      	adds	r5, r0, #0
  2b6866:	6860      	ldr	r0, [r4, #4]
  2b6868:	6803      	ldr	r3, [r0, #0]
  2b686a:	685b      	ldr	r3, [r3, #4]
  2b686c:	4798      	blx	r3
  2b686e:	6923      	ldr	r3, [r4, #16]
  2b6870:	6aa0      	ldr	r0, [r4, #40]
  2b6872:	2102      	movs	r1, #2
  2b6874:	6063      	str	r3, [r4, #4]
  2b6876:	f001 fdc3 	bl	2b8400 <_ZN11AnalogStick10switchModeENS_4ModeE>
  2b687a:	2d00      	cmp	r5, #0
  2b687c:	d003      	beq.n	2b6886 <_ZN11CHudManager6flyingEv+0x2e>
  2b687e:	6860      	ldr	r0, [r4, #4]
  2b6880:	6803      	ldr	r3, [r0, #0]
  2b6882:	681b      	ldr	r3, [r3, #0]
  2b6884:	4798      	blx	r3
  2b6886:	bd70      	pop	{r4, r5, r6, pc}
