/* _ZN11CWalkingHud10showSprintEb
 * CWalkingHud::showSprint(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56710
 * Address: 0x002b7f39  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: CWalkingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56710
 * Status: analysis listing
 */

002b7f38 <_ZN11CWalkingHud10showSprintEb>:
  2b7f38:	b510      	push	{r4, lr}
  2b7f3a:	1c04      	adds	r4, r0, #0
  2b7f3c:	2900      	cmp	r1, #0
  2b7f3e:	d009      	beq.n	2b7f54 <_ZN11CWalkingHud10showSprintEb+0x1c>
  2b7f40:	6803      	ldr	r3, [r0, #0]
  2b7f42:	689b      	ldr	r3, [r3, #8]
  2b7f44:	4798      	blx	r3
  2b7f46:	2800      	cmp	r0, #0
  2b7f48:	d10e      	bne.n	2b7f68 <_ZN11CWalkingHud10showSprintEb+0x30>
  2b7f4a:	68e2      	ldr	r2, [r4, #12]
  2b7f4c:	2304      	movs	r3, #4
  2b7f4e:	4313      	orrs	r3, r2
  2b7f50:	60e3      	str	r3, [r4, #12]
  2b7f52:	bd10      	pop	{r4, pc}
  2b7f54:	6903      	ldr	r3, [r0, #16]
  2b7f56:	6f18      	ldr	r0, [r3, #112]
  2b7f58:	6803      	ldr	r3, [r0, #0]
  2b7f5a:	68db      	ldr	r3, [r3, #12]
  2b7f5c:	4798      	blx	r3
  2b7f5e:	68e3      	ldr	r3, [r4, #12]
  2b7f60:	2204      	movs	r2, #4
  2b7f62:	4393      	bics	r3, r2
  2b7f64:	60e3      	str	r3, [r4, #12]
  2b7f66:	e7f4      	b.n	2b7f52 <_ZN11CWalkingHud10showSprintEb+0x1a>
  2b7f68:	6923      	ldr	r3, [r4, #16]
  2b7f6a:	6f18      	ldr	r0, [r3, #112]
  2b7f6c:	6803      	ldr	r3, [r0, #0]
  2b7f6e:	691b      	ldr	r3, [r3, #16]
  2b7f70:	4798      	blx	r3
  2b7f72:	e7ea      	b.n	2b7f4a <_ZN11CWalkingHud10showSprintEb+0x12>
