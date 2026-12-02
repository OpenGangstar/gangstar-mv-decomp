/* _ZN7Mission7messageEi
 * Mission::message(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69725
 * Address: 0x002e51e1  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69725
 * Status: analysis listing
 */

002e51e0 <_ZN7Mission7messageEi>:
  2e51e0:	b570      	push	{r4, r5, r6, lr}
  2e51e2:	4d15      	ldr	r5, [pc, #84]	(2e5238 <_ZN7Mission7messageEi+0x58>)
  2e51e4:	1c0e      	adds	r6, r1, #0
  2e51e6:	6941      	ldr	r1, [r0, #20]
  2e51e8:	447d      	add	r5, pc
  2e51ea:	b082      	sub	sp, #8
  2e51ec:	1c04      	adds	r4, r0, #0
  2e51ee:	42b1      	cmp	r1, r6
  2e51f0:	d01e      	beq.n	2e5230 <_ZN7Mission7messageEi+0x50>
  2e51f2:	1c31      	adds	r1, r6, #0
  2e51f4:	f7ff fd46 	bl	2e4c84 <_ZN7Mission14setTextToPrintEi>
  2e51f8:	3601      	adds	r6, #1
  2e51fa:	d016      	beq.n	2e522a <_ZN7Mission7messageEi+0x4a>
  2e51fc:	f79f fece 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2e5200:	2300      	movs	r3, #0
  2e5202:	2165      	movs	r1, #101
  2e5204:	2200      	movs	r2, #0
  2e5206:	9300      	str	r3, [sp, #0]
  2e5208:	f089 fb90 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2e520c:	4a0b      	ldr	r2, [pc, #44]	(2e523c <_ZN7Mission7messageEi+0x5c>)
  2e520e:	6961      	ldr	r1, [r4, #20]
  2e5210:	4b0b      	ldr	r3, [pc, #44]	(2e5240 <_ZN7Mission7messageEi+0x60>)
  2e5212:	60a2      	str	r2, [r4, #8]
  2e5214:	60e2      	str	r2, [r4, #12]
  2e5216:	58eb      	ldr	r3, [r5, r3]
  2e5218:	6818      	ldr	r0, [r3, #0]
  2e521a:	23cc      	movs	r3, #204
  2e521c:	58c0      	ldr	r0, [r0, r3]
  2e521e:	6803      	ldr	r3, [r0, #0]
  2e5220:	6c5c      	ldr	r4, [r3, #68]
  2e5222:	230a      	movs	r3, #10
  2e5224:	47a0      	blx	r4
  2e5226:	b002      	add	sp, #8
  2e5228:	bd70      	pop	{r4, r5, r6, pc}
  2e522a:	6961      	ldr	r1, [r4, #20]
  2e522c:	2200      	movs	r2, #0
  2e522e:	e7ef      	b.n	2e5210 <_ZN7Mission7messageEi+0x30>
  2e5230:	1c4b      	adds	r3, r1, #1
  2e5232:	d0fb      	beq.n	2e522c <_ZN7Mission7messageEi+0x4c>
  2e5234:	4a01      	ldr	r2, [pc, #4]	(2e523c <_ZN7Mission7messageEi+0x5c>)
  2e5236:	e7eb      	b.n	2e5210 <_ZN7Mission7messageEi+0x30>
  2e5238:	0038e99c 	.word	0x0038e99c
  2e523c:	00000bb8 	.word	0x00000bb8
  2e5240:	000034a4 	.word	0x000034a4
