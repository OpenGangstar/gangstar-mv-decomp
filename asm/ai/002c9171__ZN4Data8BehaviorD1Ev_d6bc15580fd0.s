/* _ZN4Data8BehaviorD1Ev
 * Data::Behavior::~Behavior()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68816
 * Address: 0x002c9171  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of ai:Data::Behavior
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68816
 * Status: analysis listing
 */

002c9170 <_ZN4Data8BehaviorD1Ev>:
  2c9170:	b570      	push	{r4, r5, r6, lr}
  2c9172:	4e1a      	ldr	r6, [pc, #104]	(2c91dc <_ZN4Data8BehaviorD1Ev+0x6c>)
  2c9174:	4b1a      	ldr	r3, [pc, #104]	(2c91e0 <_ZN4Data8BehaviorD1Ev+0x70>)
  2c9176:	1c05      	adds	r5, r0, #0
  2c9178:	447e      	add	r6, pc
  2c917a:	58f3      	ldr	r3, [r6, r3]
  2c917c:	3308      	adds	r3, #8
  2c917e:	6003      	str	r3, [r0, #0]
  2c9180:	6943      	ldr	r3, [r0, #20]
  2c9182:	2b00      	cmp	r3, #0
  2c9184:	d015      	beq.n	2c91b2 <_ZN4Data8BehaviorD1Ev+0x42>
  2c9186:	1f1a      	subs	r2, r3, #4
  2c9188:	6812      	ldr	r2, [r2, #0]
  2c918a:	0050      	lsls	r0, r2, #1
  2c918c:	1880      	adds	r0, r0, r2
  2c918e:	00c0      	lsls	r0, r0, #3
  2c9190:	1818      	adds	r0, r3, r0
  2c9192:	4283      	cmp	r3, r0
  2c9194:	d101      	bne.n	2c919a <_ZN4Data8BehaviorD1Ev+0x2a>
  2c9196:	e009      	b.n	2c91ac <_ZN4Data8BehaviorD1Ev+0x3c>
  2c9198:	1c20      	adds	r0, r4, #0
  2c919a:	1c04      	adds	r4, r0, #0
  2c919c:	3c18      	subs	r4, #24
  2c919e:	6823      	ldr	r3, [r4, #0]
  2c91a0:	1c20      	adds	r0, r4, #0
  2c91a2:	681b      	ldr	r3, [r3, #0]
  2c91a4:	4798      	blx	r3
  2c91a6:	6968      	ldr	r0, [r5, #20]
  2c91a8:	42a0      	cmp	r0, r4
  2c91aa:	d1f5      	bne.n	2c9198 <_ZN4Data8BehaviorD1Ev+0x28>
  2c91ac:	3808      	subs	r0, #8
  2c91ae:	f7b8 f933 	bl	281418 <_ZdaPv>
  2c91b2:	6a28      	ldr	r0, [r5, #32]
  2c91b4:	2800      	cmp	r0, #0
  2c91b6:	d001      	beq.n	2c91bc <_ZN4Data8BehaviorD1Ev+0x4c>
  2c91b8:	f7b8 f92e 	bl	281418 <_ZdaPv>
  2c91bc:	6aa8      	ldr	r0, [r5, #40]
  2c91be:	2800      	cmp	r0, #0
  2c91c0:	d001      	beq.n	2c91c6 <_ZN4Data8BehaviorD1Ev+0x56>
  2c91c2:	f7b8 f929 	bl	281418 <_ZdaPv>
  2c91c6:	4b07      	ldr	r3, [pc, #28]	(2c91e4 <_ZN4Data8BehaviorD1Ev+0x74>)
  2c91c8:	68e8      	ldr	r0, [r5, #12]
  2c91ca:	58f3      	ldr	r3, [r6, r3]
  2c91cc:	3308      	adds	r3, #8
  2c91ce:	602b      	str	r3, [r5, #0]
  2c91d0:	2800      	cmp	r0, #0
  2c91d2:	d001      	beq.n	2c91d8 <_ZN4Data8BehaviorD1Ev+0x68>
  2c91d4:	f7b8 f920 	bl	281418 <_ZdaPv>
  2c91d8:	1c28      	adds	r0, r5, #0
  2c91da:	bd70      	pop	{r4, r5, r6, pc}
  2c91dc:	003aaa0c 	.word	0x003aaa0c
  2c91e0:	0000258c 	.word	0x0000258c
  2c91e4:	0000191c 	.word	0x0000191c
