/* _Z12fs_open_funcPKcS0_
 * fs_open_func(char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48304
 * Address: 0x003569ed  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:fs_open_func; source-marker subsystem differs:ui
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48304
 * Status: analysis listing
 */

003569ec <_Z12fs_open_funcPKcS0_>:
  3569ec:	b570      	push	{r4, r5, r6, lr}
  3569ee:	4b08      	ldr	r3, [pc, #32]	(356a10 <_Z12fs_open_funcPKcS0_+0x24>)
  3569f0:	4908      	ldr	r1, [pc, #32]	(356a14 <_Z12fs_open_funcPKcS0_+0x28>)
  3569f2:	1c05      	adds	r5, r0, #0
  3569f4:	447b      	add	r3, pc
  3569f6:	1859      	adds	r1, r3, r1
  3569f8:	4a07      	ldr	r2, [pc, #28]	(356a18 <_Z12fs_open_funcPKcS0_+0x2c>)
  3569fa:	202c      	movs	r0, #44
  3569fc:	2301      	movs	r3, #1
  3569fe:	f72a fd8f 	bl	281520 <_Z11CustomAllocjPKcii>
  356a02:	1c29      	adds	r1, r5, #0
  356a04:	1c04      	adds	r4, r0, #0
  356a06:	f0aa f983 	bl	400d10 <_ZN6glitch2io12CGlfReadFileC1EPKc>
  356a0a:	1c20      	adds	r0, r4, #0
  356a0c:	bd70      	pop	{r4, r5, r6, pc}
  356a0e:	46c0      	nop			(mov r8, r8)
  356a10:	0031d190 	.word	0x0031d190
  356a14:	fff4f7a4 	.word	0xfff4f7a4
  356a18:	0000059c 	.word	0x0000059c
