/* _ZN12DebugConsole11getInstanceEv
 * DebugConsole::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47215
 * Address: 0x00372b6d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugConsole
 * Source file candidate: DebugConsole.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47215
 * Status: analysis listing
 */

00372b6c <_ZN12DebugConsole11getInstanceEv>:
  372b6c:	b570      	push	{r4, r5, r6, lr}
  372b6e:	4b08      	ldr	r3, [pc, #32]	(372b90 <_ZN12DebugConsole11getInstanceEv+0x24>)
  372b70:	4a08      	ldr	r2, [pc, #32]	(372b94 <_ZN12DebugConsole11getInstanceEv+0x28>)
  372b72:	447b      	add	r3, pc
  372b74:	589d      	ldr	r5, [r3, r2]
  372b76:	682c      	ldr	r4, [r5, #0]
  372b78:	2c00      	cmp	r4, #0
  372b7a:	d001      	beq.n	372b80 <_ZN12DebugConsole11getInstanceEv+0x14>
  372b7c:	1c20      	adds	r0, r4, #0
  372b7e:	bd70      	pop	{r4, r5, r6, pc}
  372b80:	2001      	movs	r0, #1
  372b82:	f70e fdcf 	bl	281724 <_Znwj>
  372b86:	1c04      	adds	r4, r0, #0
  372b88:	f7ff ff38 	bl	3729fc <_ZN12DebugConsoleC1Ev>
  372b8c:	602c      	str	r4, [r5, #0]
  372b8e:	e7f5      	b.n	372b7c <_ZN12DebugConsole11getInstanceEv+0x10>
  372b90:	00301012 	.word	0x00301012
  372b94:	00003144 	.word	0x00003144
