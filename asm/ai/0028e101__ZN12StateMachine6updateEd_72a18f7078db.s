/* _ZN12StateMachine6updateEd
 * StateMachine::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67710
 * Address: 0x0028e101  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: StateMachine.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67710
 * Status: analysis listing
 */

0028e100 <_ZN12StateMachine6updateEd>:
  28e100:	b570      	push	{r4, r5, r6, lr}
  28e102:	6182      	str	r2, [r0, #24]
  28e104:	61c3      	str	r3, [r0, #28]
  28e106:	6902      	ldr	r2, [r0, #16]
  28e108:	68c3      	ldr	r3, [r0, #12]
  28e10a:	4912      	ldr	r1, [pc, #72]	(28e154 <_ZN12StateMachine6updateEd+0x54>)
  28e10c:	1c05      	adds	r5, r0, #0
  28e10e:	1ad0      	subs	r0, r2, r3
  28e110:	1080      	asrs	r0, r0, #2
  28e112:	4479      	add	r1, pc
  28e114:	2800      	cmp	r0, #0
  28e116:	d014      	beq.n	28e142 <_ZN12StateMachine6updateEd+0x42>
  28e118:	480f      	ldr	r0, [pc, #60]	(28e158 <_ZN12StateMachine6updateEd+0x58>)
  28e11a:	5809      	ldr	r1, [r1, r0]
  28e11c:	7809      	ldrb	r1, [r1, #0]
  28e11e:	2900      	cmp	r1, #0
  28e120:	d010      	beq.n	28e144 <_ZN12StateMachine6updateEd+0x44>
  28e122:	2200      	movs	r2, #0
  28e124:	2400      	movs	r4, #0
  28e126:	0092      	lsls	r2, r2, #2
  28e128:	58d0      	ldr	r0, [r2, r3]
  28e12a:	1c29      	adds	r1, r5, #0
  28e12c:	3401      	adds	r4, #1
  28e12e:	6803      	ldr	r3, [r0, #0]
  28e130:	699b      	ldr	r3, [r3, #24]
  28e132:	4798      	blx	r3
  28e134:	68eb      	ldr	r3, [r5, #12]
  28e136:	6929      	ldr	r1, [r5, #16]
  28e138:	1c22      	adds	r2, r4, #0
  28e13a:	1ac9      	subs	r1, r1, r3
  28e13c:	1089      	asrs	r1, r1, #2
  28e13e:	428c      	cmp	r4, r1
  28e140:	d3f1      	bcc.n	28e126 <_ZN12StateMachine6updateEd+0x26>
  28e142:	bd70      	pop	{r4, r5, r6, pc}
  28e144:	3a04      	subs	r2, #4
  28e146:	6810      	ldr	r0, [r2, #0]
  28e148:	1c29      	adds	r1, r5, #0
  28e14a:	6803      	ldr	r3, [r0, #0]
  28e14c:	699b      	ldr	r3, [r3, #24]
  28e14e:	4798      	blx	r3
  28e150:	e7f7      	b.n	28e142 <_ZN12StateMachine6updateEd+0x42>
  28e152:	46c0      	nop			(mov r8, r8)
  28e154:	003e5a72 	.word	0x003e5a72
  28e158:	00003344 	.word	0x00003344
