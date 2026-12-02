/* _ZN14ScriptCommands9ActorMove5setupEv
 * ScriptCommands::ActorMove::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47465
 * Address: 0x002f1cf1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47465
 * Status: analysis listing
 */

002f1cf0 <_ZN14ScriptCommands9ActorMove5setupEv>:
  2f1cf0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2f1cf2:	1c04      	adds	r4, r0, #0
  2f1cf4:	69e1      	ldr	r1, [r4, #28]
  2f1cf6:	6840      	ldr	r0, [r0, #4]
  2f1cf8:	f7f6 f8be 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1cfc:	4906      	ldr	r1, [pc, #24]	(2f1d18 <_ZN14ScriptCommands9ActorMove5setupEv+0x28>)
  2f1cfe:	6807      	ldr	r7, [r0, #0]
  2f1d00:	1c06      	adds	r6, r0, #0
  2f1d02:	6920      	ldr	r0, [r4, #16]
  2f1d04:	f78d ea42 	blx	27f18c <_stack+0x1ff18c>
  2f1d08:	25be      	movs	r5, #190
  2f1d0a:	006d      	lsls	r5, r5, #1
  2f1d0c:	597b      	ldr	r3, [r7, r5]
  2f1d0e:	1c01      	adds	r1, r0, #0
  2f1d10:	6962      	ldr	r2, [r4, #20]
  2f1d12:	1c30      	adds	r0, r6, #0
  2f1d14:	4798      	blx	r3
  2f1d16:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2f1d18:	3c8efa35 	.word	0x3c8efa35
