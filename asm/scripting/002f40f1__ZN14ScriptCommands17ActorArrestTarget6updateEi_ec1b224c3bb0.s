/* _ZN14ScriptCommands17ActorArrestTarget6updateEi
 * ScriptCommands::ActorArrestTarget::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60455
 * Address: 0x002f40f1  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60455
 * Status: analysis listing
 */

002f40f0 <_ZN14ScriptCommands17ActorArrestTarget6updateEi>:
  2f40f0:	b570      	push	{r4, r5, r6, lr}
  2f40f2:	1c03      	adds	r3, r0, #0
  2f40f4:	6959      	ldr	r1, [r3, #20]
  2f40f6:	6840      	ldr	r0, [r0, #4]
  2f40f8:	f7f3 febe 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f40fc:	4b15      	ldr	r3, [pc, #84]	(2f4154 <_ZN14ScriptCommands17ActorArrestTarget6updateEi+0x64>)
  2f40fe:	4c16      	ldr	r4, [pc, #88]	(2f4158 <_ZN14ScriptCommands17ActorArrestTarget6updateEi+0x68>)
  2f4100:	1c05      	adds	r5, r0, #0
  2f4102:	58c2      	ldr	r2, [r0, r3]
  2f4104:	4b15      	ldr	r3, [pc, #84]	(2f415c <_ZN14ScriptCommands17ActorArrestTarget6updateEi+0x6c>)
  2f4106:	447c      	add	r4, pc
  2f4108:	58e3      	ldr	r3, [r4, r3]
  2f410a:	681c      	ldr	r4, [r3, #0]
  2f410c:	1c21      	adds	r1, r4, #0
  2f410e:	1e48      	subs	r0, r1, #1
  2f4110:	4181      	sbcs	r1, r0
  2f4112:	1d23      	adds	r3, r4, #4
  2f4114:	4249      	negs	r1, r1
  2f4116:	400b      	ands	r3, r1
  2f4118:	4293      	cmp	r3, r2
  2f411a:	d001      	beq.n	2f4120 <_ZN14ScriptCommands17ActorArrestTarget6updateEi+0x30>
  2f411c:	2001      	movs	r0, #1
  2f411e:	bd70      	pop	{r4, r5, r6, pc}
  2f4120:	4b0f      	ldr	r3, [pc, #60]	(2f4160 <_ZN14ScriptCommands17ActorArrestTarget6updateEi+0x70>)
  2f4122:	5ce3      	ldrb	r3, [r4, r3]
  2f4124:	2b00      	cmp	r3, #0
  2f4126:	d00a      	beq.n	2f413e <_ZN14ScriptCommands17ActorArrestTarget6updateEi+0x4e>
  2f4128:	23ea      	movs	r3, #234
  2f412a:	00db      	lsls	r3, r3, #3
  2f412c:	2200      	movs	r2, #0
  2f412e:	54e2      	strb	r2, [r4, r3]
  2f4130:	682a      	ldr	r2, [r5, #0]
  2f4132:	23cc      	movs	r3, #204
  2f4134:	1c28      	adds	r0, r5, #0
  2f4136:	58d3      	ldr	r3, [r2, r3]
  2f4138:	2108      	movs	r1, #8
  2f413a:	4798      	blx	r3
  2f413c:	e7ee      	b.n	2f411c <_ZN14ScriptCommands17ActorArrestTarget6updateEi+0x2c>
  2f413e:	2201      	movs	r2, #1
  2f4140:	1c20      	adds	r0, r4, #0
  2f4142:	2100      	movs	r1, #0
  2f4144:	f035 fc74 	bl	329a30 <_ZN6Player10_SetTargetEP11LevelObjectb>
  2f4148:	23ea      	movs	r3, #234
  2f414a:	00db      	lsls	r3, r3, #3
  2f414c:	2201      	movs	r2, #1
  2f414e:	54e2      	strb	r2, [r4, r3]
  2f4150:	e7ee      	b.n	2f4130 <_ZN14ScriptCommands17ActorArrestTarget6updateEi+0x40>
  2f4152:	46c0      	nop			(mov r8, r8)
  2f4154:	0000064c 	.word	0x0000064c
  2f4158:	0037fa7e 	.word	0x0037fa7e
  2f415c:	00002844 	.word	0x00002844
  2f4160:	00000749 	.word	0x00000749
