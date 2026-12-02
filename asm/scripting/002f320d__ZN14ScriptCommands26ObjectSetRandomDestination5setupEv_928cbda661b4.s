/* _ZN14ScriptCommands26ObjectSetRandomDestination5setupEv
 * ScriptCommands::ObjectSetRandomDestination::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58802
 * Address: 0x002f320d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58802
 * Status: analysis listing
 */

002f320c <_ZN14ScriptCommands26ObjectSetRandomDestination5setupEv>:
  2f320c:	b510      	push	{r4, lr}
  2f320e:	1c03      	adds	r3, r0, #0
  2f3210:	6959      	ldr	r1, [r3, #20]
  2f3212:	6840      	ldr	r0, [r0, #4]
  2f3214:	f7f4 fe30 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3218:	4c08      	ldr	r4, [pc, #32]	(2f323c <_ZN14ScriptCommands26ObjectSetRandomDestination5setupEv+0x30>)
  2f321a:	4b09      	ldr	r3, [pc, #36]	(2f3240 <_ZN14ScriptCommands26ObjectSetRandomDestination5setupEv+0x34>)
  2f321c:	447c      	add	r4, pc
  2f321e:	58e2      	ldr	r2, [r4, r3]
  2f3220:	2324      	movs	r3, #36
  2f3222:	5cc3      	ldrb	r3, [r0, r3]
  2f3224:	56d3      	ldrsb	r3, [r2, r3]
  2f3226:	2b08      	cmp	r3, #8
  2f3228:	d000      	beq.n	2f322c <_ZN14ScriptCommands26ObjectSetRandomDestination5setupEv+0x20>
  2f322a:	bd10      	pop	{r4, pc}
  2f322c:	238a      	movs	r3, #138
  2f322e:	00db      	lsls	r3, r3, #3
  2f3230:	5cc3      	ldrb	r3, [r0, r3]
  2f3232:	2b00      	cmp	r3, #0
  2f3234:	d1f9      	bne.n	2f322a <_ZN14ScriptCommands26ObjectSetRandomDestination5setupEv+0x1e>
  2f3236:	f023 f88f 	bl	316358 <_ZN9Character20setRandomDestinationEv>
  2f323a:	e7f6      	b.n	2f322a <_ZN14ScriptCommands26ObjectSetRandomDestination5setupEv+0x1e>
  2f323c:	00380968 	.word	0x00380968
  2f3240:	000005a4 	.word	0x000005a4
