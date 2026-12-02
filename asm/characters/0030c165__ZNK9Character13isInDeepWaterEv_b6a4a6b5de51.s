/* _ZNK9Character13isInDeepWaterEv
 * Character::isInDeepWater() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53216
 * Address: 0x0030c165  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53216
 * Status: analysis listing
 */

0030c164 <_ZNK9Character13isInDeepWaterEv>:
  30c164:	b570      	push	{r4, r5, r6, lr}
  30c166:	1c04      	adds	r4, r0, #0
  30c168:	f7ff ffec 	bl	30c144 <_ZNK9Character9isInWaterEv>
  30c16c:	2500      	movs	r5, #0
  30c16e:	2800      	cmp	r0, #0
  30c170:	d00d      	beq.n	30c18e <_ZNK9Character13isInDeepWaterEv+0x2a>
  30c172:	69a3      	ldr	r3, [r4, #24]
  30c174:	4908      	ldr	r1, [pc, #32]	(30c198 <_ZNK9Character13isInDeepWaterEv+0x34>)
  30c176:	6898      	ldr	r0, [r3, #8]
  30c178:	f772 eb94 	blx	27e8a4 <_stack+0x1fe8a4>
  30c17c:	4b07      	ldr	r3, [pc, #28]	(30c19c <_ZNK9Character13isInDeepWaterEv+0x38>)
  30c17e:	1c01      	adds	r1, r0, #0
  30c180:	58e0      	ldr	r0, [r4, r3]
  30c182:	f772 ed2e 	blx	27ebe0 <_stack+0x1febe0>
  30c186:	2800      	cmp	r0, #0
  30c188:	d103      	bne.n	30c192 <_ZNK9Character13isInDeepWaterEv+0x2e>
  30c18a:	062d      	lsls	r5, r5, #24
  30c18c:	0e2d      	lsrs	r5, r5, #24
  30c18e:	1c28      	adds	r0, r5, #0
  30c190:	bd70      	pop	{r4, r5, r6, pc}
  30c192:	2501      	movs	r5, #1
  30c194:	e7f9      	b.n	30c18a <_ZNK9Character13isInDeepWaterEv+0x26>
  30c196:	46c0      	nop			(mov r8, r8)
  30c198:	430c0000 	.word	0x430c0000
  30c19c:	0000054c 	.word	0x0000054c
