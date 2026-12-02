/* _ZN14ScriptCommands9ActorDown5setupEv
 * ScriptCommands::ActorDown::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46886
 * Address: 0x002f3ff5  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46886
 * Status: analysis listing
 */

002f3ff4 <_ZN14ScriptCommands9ActorDown5setupEv>:
  2f3ff4:	b570      	push	{r4, r5, r6, lr}
  2f3ff6:	6843      	ldr	r3, [r0, #4]
  2f3ff8:	695c      	ldr	r4, [r3, #20]
  2f3ffa:	23b5      	movs	r3, #181
  2f3ffc:	00db      	lsls	r3, r3, #3
  2f3ffe:	5ce3      	ldrb	r3, [r4, r3]
  2f4000:	2b00      	cmp	r3, #0
  2f4002:	d000      	beq.n	2f4006 <_ZN14ScriptCommands9ActorDown5setupEv+0x12>
  2f4004:	bd70      	pop	{r4, r5, r6, pc}
  2f4006:	4b0f      	ldr	r3, [pc, #60]	(2f4044 <_ZN14ScriptCommands9ActorDown5setupEv+0x50>)
  2f4008:	58e6      	ldr	r6, [r4, r3]
  2f400a:	f78e f9fd 	bl	282408 <_ZN11Application11GetInstanceEv>
  2f400e:	4b0e      	ldr	r3, [pc, #56]	(2f4048 <_ZN14ScriptCommands9ActorDown5setupEv+0x54>)
  2f4010:	58c3      	ldr	r3, [r0, r3]
  2f4012:	6a18      	ldr	r0, [r3, #32]
  2f4014:	6803      	ldr	r3, [r0, #0]
  2f4016:	691b      	ldr	r3, [r3, #16]
  2f4018:	4798      	blx	r3
  2f401a:	1c05      	adds	r5, r0, #0
  2f401c:	1c20      	adds	r0, r4, #0
  2f401e:	f018 fa27 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  2f4022:	2800      	cmp	r0, #0
  2f4024:	d008      	beq.n	2f4038 <_ZN14ScriptCommands9ActorDown5setupEv+0x44>
  2f4026:	22fa      	movs	r2, #250
  2f4028:	0052      	lsls	r2, r2, #1
  2f402a:	18b3      	adds	r3, r6, r2
  2f402c:	429d      	cmp	r5, r3
  2f402e:	d303      	bcc.n	2f4038 <_ZN14ScriptCommands9ActorDown5setupEv+0x44>
  2f4030:	1c20      	adds	r0, r4, #0
  2f4032:	f01c fd75 	bl	310b20 <_ZN9Character5getUpEv>
  2f4036:	e7e5      	b.n	2f4004 <_ZN14ScriptCommands9ActorDown5setupEv+0x10>
  2f4038:	23fa      	movs	r3, #250
  2f403a:	00db      	lsls	r3, r3, #3
  2f403c:	18f6      	adds	r6, r6, r3
  2f403e:	42b5      	cmp	r5, r6
  2f4040:	d3e0      	bcc.n	2f4004 <_ZN14ScriptCommands9ActorDown5setupEv+0x10>
  2f4042:	e7f5      	b.n	2f4030 <_ZN14ScriptCommands9ActorDown5setupEv+0x3c>
  2f4044:	000005ac 	.word	0x000005ac
  2f4048:	000179bc 	.word	0x000179bc
