/* _ZN9Character7onEventEPK6IEventPK12EventManager
 * Character::onEvent(IEvent const*, EventManager const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54338
 * Address: 0x0031c129  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54338
 * Status: analysis listing
 */

0031c128 <_ZN9Character7onEventEPK6IEventPK12EventManager>:
  31c128:	b570      	push	{r4, r5, r6, lr}
  31c12a:	680b      	ldr	r3, [r1, #0]
  31c12c:	1c04      	adds	r4, r0, #0
  31c12e:	1c08      	adds	r0, r1, #0
  31c130:	689b      	ldr	r3, [r3, #8]
  31c132:	1c0e      	adds	r6, r1, #0
  31c134:	4798      	blx	r3
  31c136:	2815      	cmp	r0, #21
  31c138:	d01d      	beq.n	31c176 <_ZN9Character7onEventEPK6IEventPK12EventManager+0x4e>
  31c13a:	2816      	cmp	r0, #22
  31c13c:	d01b      	beq.n	31c176 <_ZN9Character7onEventEPK6IEventPK12EventManager+0x4e>
  31c13e:	4b25      	ldr	r3, [pc, #148]	(31c1d4 <_ZN9Character7onEventEPK6IEventPK12EventManager+0xac>)
  31c140:	58e2      	ldr	r2, [r4, r3]
  31c142:	4295      	cmp	r5, r2
  31c144:	d01c      	beq.n	31c180 <_ZN9Character7onEventEPK6IEventPK12EventManager+0x58>
  31c146:	23ac      	movs	r3, #172
  31c148:	00db      	lsls	r3, r3, #3
  31c14a:	58e2      	ldr	r2, [r4, r3]
  31c14c:	4295      	cmp	r5, r2
  31c14e:	d01e      	beq.n	31c18e <_ZN9Character7onEventEPK6IEventPK12EventManager+0x66>
  31c150:	4b21      	ldr	r3, [pc, #132]	(31c1d8 <_ZN9Character7onEventEPK6IEventPK12EventManager+0xb0>)
  31c152:	58e3      	ldr	r3, [r4, r3]
  31c154:	055a      	lsls	r2, r3, #21
  31c156:	d420      	bmi.n	31c19a <_ZN9Character7onEventEPK6IEventPK12EventManager+0x72>
  31c158:	6822      	ldr	r2, [r4, #0]
  31c15a:	2386      	movs	r3, #134
  31c15c:	005b      	lsls	r3, r3, #1
  31c15e:	58d3      	ldr	r3, [r2, r3]
  31c160:	1c20      	adds	r0, r4, #0
  31c162:	4798      	blx	r3
  31c164:	42a8      	cmp	r0, r5
  31c166:	d02c      	beq.n	31c1c2 <_ZN9Character7onEventEPK6IEventPK12EventManager+0x9a>
  31c168:	6823      	ldr	r3, [r4, #0]
  31c16a:	1c20      	adds	r0, r4, #0
  31c16c:	6a1b      	ldr	r3, [r3, #32]
  31c16e:	4798      	blx	r3
  31c170:	4285      	cmp	r5, r0
  31c172:	d020      	beq.n	31c1b6 <_ZN9Character7onEventEPK6IEventPK12EventManager+0x8e>
  31c174:	bd70      	pop	{r4, r5, r6, pc}
  31c176:	4b17      	ldr	r3, [pc, #92]	(31c1d4 <_ZN9Character7onEventEPK6IEventPK12EventManager+0xac>)
  31c178:	68b5      	ldr	r5, [r6, #8]
  31c17a:	58e2      	ldr	r2, [r4, r3]
  31c17c:	4295      	cmp	r5, r2
  31c17e:	d1e2      	bne.n	31c146 <_ZN9Character7onEventEPK6IEventPK12EventManager+0x1e>
  31c180:	2200      	movs	r2, #0
  31c182:	50e2      	str	r2, [r4, r3]
  31c184:	23ac      	movs	r3, #172
  31c186:	00db      	lsls	r3, r3, #3
  31c188:	58e2      	ldr	r2, [r4, r3]
  31c18a:	4295      	cmp	r5, r2
  31c18c:	d1e0      	bne.n	31c150 <_ZN9Character7onEventEPK6IEventPK12EventManager+0x28>
  31c18e:	2200      	movs	r2, #0
  31c190:	50e2      	str	r2, [r4, r3]
  31c192:	4b11      	ldr	r3, [pc, #68]	(31c1d8 <_ZN9Character7onEventEPK6IEventPK12EventManager+0xb0>)
  31c194:	58e3      	ldr	r3, [r4, r3]
  31c196:	055a      	lsls	r2, r3, #21
  31c198:	d5de      	bpl.n	31c158 <_ZN9Character7onEventEPK6IEventPK12EventManager+0x30>
  31c19a:	6822      	ldr	r2, [r4, #0]
  31c19c:	2386      	movs	r3, #134
  31c19e:	005b      	lsls	r3, r3, #1
  31c1a0:	58d3      	ldr	r3, [r2, r3]
  31c1a2:	1c20      	adds	r0, r4, #0
  31c1a4:	4798      	blx	r3
  31c1a6:	2800      	cmp	r0, #0
  31c1a8:	d0d6      	beq.n	31c158 <_ZN9Character7onEventEPK6IEventPK12EventManager+0x30>
  31c1aa:	6823      	ldr	r3, [r4, #0]
  31c1ac:	1c20      	adds	r0, r4, #0
  31c1ae:	6a1b      	ldr	r3, [r3, #32]
  31c1b0:	4798      	blx	r3
  31c1b2:	4285      	cmp	r5, r0
  31c1b4:	d1de      	bne.n	31c174 <_ZN9Character7onEventEPK6IEventPK12EventManager+0x4c>
  31c1b6:	6823      	ldr	r3, [r4, #0]
  31c1b8:	1c20      	adds	r0, r4, #0
  31c1ba:	2100      	movs	r1, #0
  31c1bc:	69db      	ldr	r3, [r3, #28]
  31c1be:	4798      	blx	r3
  31c1c0:	e7d8      	b.n	31c174 <_ZN9Character7onEventEPK6IEventPK12EventManager+0x4c>
  31c1c2:	6822      	ldr	r2, [r4, #0]
  31c1c4:	2384      	movs	r3, #132
  31c1c6:	005b      	lsls	r3, r3, #1
  31c1c8:	58d3      	ldr	r3, [r2, r3]
  31c1ca:	1c20      	adds	r0, r4, #0
  31c1cc:	2100      	movs	r1, #0
  31c1ce:	4798      	blx	r3
  31c1d0:	e7ca      	b.n	31c168 <_ZN9Character7onEventEPK6IEventPK12EventManager+0x40>
  31c1d2:	46c0      	nop			(mov r8, r8)
  31c1d4:	0000064c 	.word	0x0000064c
  31c1d8:	00000584 	.word	0x00000584
