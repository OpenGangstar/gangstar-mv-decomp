/* _ZN14GSGameloftLogo4ctorEPK12StateMachine
 * GSGameloftLogo::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65385
 * Address: 0x0029a12d  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSGameloftLogo
 * Source file candidate: GSGameloftLogo.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65385
 * Status: analysis listing
 */

0029a12c <_ZN14GSGameloftLogo4ctorEPK12StateMachine>:
  29a12c:	b5f0      	push	{r4, r5, r6, r7, lr}
  29a12e:	4c19      	ldr	r4, [pc, #100]	(29a194 <_ZN14GSGameloftLogo4ctorEPK12StateMachine+0x68>)
  29a130:	6843      	ldr	r3, [r0, #4]
  29a132:	b083      	sub	sp, #12
  29a134:	447c      	add	r4, pc
  29a136:	1c05      	adds	r5, r0, #0
  29a138:	2b00      	cmp	r3, #0
  29a13a:	d005      	beq.n	29a148 <_ZN14GSGameloftLogo4ctorEPK12StateMachine+0x1c>
  29a13c:	4b16      	ldr	r3, [pc, #88]	(29a198 <_ZN14GSGameloftLogo4ctorEPK12StateMachine+0x6c>)
  29a13e:	b003      	add	sp, #12
  29a140:	18e4      	adds	r4, r4, r3
  29a142:	2300      	movs	r3, #0
  29a144:	7323      	strb	r3, [r4, #12]
  29a146:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29a148:	4b14      	ldr	r3, [pc, #80]	(29a19c <_ZN14GSGameloftLogo4ctorEPK12StateMachine+0x70>)
  29a14a:	4915      	ldr	r1, [pc, #84]	(29a1a0 <_ZN14GSGameloftLogo4ctorEPK12StateMachine+0x74>)
  29a14c:	58e6      	ldr	r6, [r4, r3]
  29a14e:	1861      	adds	r1, r4, r1
  29a150:	6830      	ldr	r0, [r6, #0]
  29a152:	6803      	ldr	r3, [r0, #0]
  29a154:	69db      	ldr	r3, [r3, #28]
  29a156:	4798      	blx	r3
  29a158:	2800      	cmp	r0, #0
  29a15a:	d0ef      	beq.n	29a13c <_ZN14GSGameloftLogo4ctorEPK12StateMachine+0x10>
  29a15c:	4911      	ldr	r1, [pc, #68]	(29a1a4 <_ZN14GSGameloftLogo4ctorEPK12StateMachine+0x78>)
  29a15e:	2226      	movs	r2, #38
  29a160:	9001      	str	r0, [sp, #4]
  29a162:	1861      	adds	r1, r4, r1
  29a164:	2301      	movs	r3, #1
  29a166:	2034      	movs	r0, #52
  29a168:	f7e7 f9da 	bl	281520 <_Z11CustomAllocjPKcii>
  29a16c:	9901      	ldr	r1, [sp, #4]
  29a16e:	1c07      	adds	r7, r0, #0
  29a170:	f0c9 fcca 	bl	363b08 <_ZN7ASpriteC1EP11IFileStream>
  29a174:	606f      	str	r7, [r5, #4]
  29a176:	6830      	ldr	r0, [r6, #0]
  29a178:	a901      	add	r1, sp, #4
  29a17a:	6803      	ldr	r3, [r0, #0]
  29a17c:	695b      	ldr	r3, [r3, #20]
  29a17e:	4798      	blx	r3
  29a180:	6868      	ldr	r0, [r5, #4]
  29a182:	2100      	movs	r1, #0
  29a184:	2200      	movs	r2, #0
  29a186:	f0c9 fb81 	bl	36388c <_ZN7ASprite9MakeImageEij>
  29a18a:	6868      	ldr	r0, [r5, #4]
  29a18c:	2100      	movs	r1, #0
  29a18e:	f0c9 f973 	bl	363478 <_ZNK7ASprite7GetAnimEi>
  29a192:	e7d3      	b.n	29a13c <_ZN14GSGameloftLogo4ctorEPK12StateMachine+0x10>
  29a194:	003d9a50 	.word	0x003d9a50
  29a198:	00379b78 	.word	0x00379b78
  29a19c:	00000aac 	.word	0x00000aac
  29a1a0:	fff44f18 	.word	0xfff44f18
  29a1a4:	fff44f28 	.word	0xfff44f28
