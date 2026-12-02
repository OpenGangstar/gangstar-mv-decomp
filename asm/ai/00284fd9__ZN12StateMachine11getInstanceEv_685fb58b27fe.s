/* _ZN12StateMachine11getInstanceEv
 * StateMachine::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48375
 * Address: 0x00284fd9  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48375
 * Status: analysis listing
 */

00284fd8 <_ZN12StateMachine11getInstanceEv>:
  284fd8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  284fda:	4c0f      	ldr	r4, [pc, #60]	(285018 <_ZN12StateMachine11getInstanceEv+0x40>)
  284fdc:	4b0f      	ldr	r3, [pc, #60]	(28501c <_ZN12StateMachine11getInstanceEv+0x44>)
  284fde:	447c      	add	r4, pc
  284fe0:	58e5      	ldr	r5, [r4, r3]
  284fe2:	682b      	ldr	r3, [r5, #0]
  284fe4:	07da      	lsls	r2, r3, #31
  284fe6:	d502      	bpl.n	284fee <_ZN12StateMachine11getInstanceEv+0x16>
  284fe8:	4e0d      	ldr	r6, [pc, #52]	(285020 <_ZN12StateMachine11getInstanceEv+0x48>)
  284fea:	59a0      	ldr	r0, [r4, r6]
  284fec:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  284fee:	1c28      	adds	r0, r5, #0
  284ff0:	f7f9 ee0e 	blx	27ec10 <_stack+0x1fec10>
  284ff4:	2800      	cmp	r0, #0
  284ff6:	d0f7      	beq.n	284fe8 <_ZN12StateMachine11getInstanceEv+0x10>
  284ff8:	4e09      	ldr	r6, [pc, #36]	(285020 <_ZN12StateMachine11getInstanceEv+0x48>)
  284ffa:	59a7      	ldr	r7, [r4, r6]
  284ffc:	1c38      	adds	r0, r7, #0
  284ffe:	f009 f823 	bl	28e048 <_ZN12StateMachineC1Ev>
  285002:	1c28      	adds	r0, r5, #0
  285004:	f7f9 ef24 	blx	27ee50 <_stack+0x1fee50>
  285008:	4b06      	ldr	r3, [pc, #24]	(285024 <_ZN12StateMachine11getInstanceEv+0x4c>)
  28500a:	1c38      	adds	r0, r7, #0
  28500c:	58e1      	ldr	r1, [r4, r3]
  28500e:	4b06      	ldr	r3, [pc, #24]	(285028 <_ZN12StateMachine11getInstanceEv+0x50>)
  285010:	58e2      	ldr	r2, [r4, r3]
  285012:	f7f9 ec18 	blx	27e844 <_stack+0x1fe844>
  285016:	e7e8      	b.n	284fea <_ZN12StateMachine11getInstanceEv+0x12>
  285018:	003eeba6 	.word	0x003eeba6
  28501c:	000024c0 	.word	0x000024c0
  285020:	00000a48 	.word	0x00000a48
  285024:	000031b4 	.word	0x000031b4
  285028:	00001220 	.word	0x00001220
