/* _ZN12SlideControl6updateEd
 * SlideControl::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58383
 * Address: 0x002be0f5  Size: 0x90
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideControl
 * Source file candidate: SlideControl.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58383
 * Status: analysis listing
 */

002be0f4 <_ZN12SlideControl6updateEd>:
  2be0f4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2be0f6:	4647      	mov	r7, r8
  2be0f8:	b480      	push	{r7}
  2be0fa:	b086      	sub	sp, #24
  2be0fc:	1c04      	adds	r4, r0, #0
  2be0fe:	f7c4 f983 	bl	282408 <_ZN11Application11GetInstanceEv>
  2be102:	2300      	movs	r3, #0
  2be104:	a905      	add	r1, sp, #20
  2be106:	aa04      	add	r2, sp, #16
  2be108:	9305      	str	r3, [sp, #20]
  2be10a:	9304      	str	r3, [sp, #16]
  2be10c:	4d1b      	ldr	r5, [pc, #108]	(2be17c <_ZN12SlideControl6updateEd+0x88>)
  2be10e:	f7c5 faeb 	bl	2836e8 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  2be112:	68e3      	ldr	r3, [r4, #12]
  2be114:	447d      	add	r5, pc
  2be116:	07da      	lsls	r2, r3, #31
  2be118:	d526      	bpl.n	2be168 <_ZN12SlideControl6updateEd+0x74>
  2be11a:	4b19      	ldr	r3, [pc, #100]	(2be180 <_ZN12SlideControl6updateEd+0x8c>)
  2be11c:	9f05      	ldr	r7, [sp, #20]
  2be11e:	6921      	ldr	r1, [r4, #16]
  2be120:	58eb      	ldr	r3, [r5, r3]
  2be122:	1c38      	adds	r0, r7, #0
  2be124:	466d      	mov	r5, sp
  2be126:	681e      	ldr	r6, [r3, #0]
  2be128:	f7c1 e830 	blx	27f18c <_stack+0x1ff18c>
  2be12c:	9b04      	ldr	r3, [sp, #16]
  2be12e:	6961      	ldr	r1, [r4, #20]
  2be130:	9000      	str	r0, [sp, #0]
  2be132:	1c18      	adds	r0, r3, #0
  2be134:	4698      	mov	r8, r3
  2be136:	f7c1 e82a 	blx	27f18c <_stack+0x1ff18c>
  2be13a:	69a1      	ldr	r1, [r4, #24]
  2be13c:	6068      	str	r0, [r5, #4]
  2be13e:	1c38      	adds	r0, r7, #0
  2be140:	f7c1 e824 	blx	27f18c <_stack+0x1ff18c>
  2be144:	69e1      	ldr	r1, [r4, #28]
  2be146:	60a8      	str	r0, [r5, #8]
  2be148:	4640      	mov	r0, r8
  2be14a:	f7c1 e820 	blx	27f18c <_stack+0x1ff18c>
  2be14e:	60e8      	str	r0, [r5, #12]
  2be150:	6833      	ldr	r3, [r6, #0]
  2be152:	4669      	mov	r1, sp
  2be154:	1c30      	adds	r0, r6, #0
  2be156:	6b9b      	ldr	r3, [r3, #56]
  2be158:	4798      	blx	r3
  2be15a:	1c01      	adds	r1, r0, #0
  2be15c:	1c42      	adds	r2, r0, #1
  2be15e:	d007      	beq.n	2be170 <_ZN12SlideControl6updateEd+0x7c>
  2be160:	6823      	ldr	r3, [r4, #0]
  2be162:	1c20      	adds	r0, r4, #0
  2be164:	6a9b      	ldr	r3, [r3, #40]
  2be166:	4798      	blx	r3
  2be168:	b006      	add	sp, #24
  2be16a:	bc04      	pop	{r2}
  2be16c:	4690      	mov	r8, r2
  2be16e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2be170:	6823      	ldr	r3, [r4, #0]
  2be172:	1c20      	adds	r0, r4, #0
  2be174:	6adb      	ldr	r3, [r3, #44]
  2be176:	4798      	blx	r3
  2be178:	e7f6      	b.n	2be168 <_ZN12SlideControl6updateEd+0x74>
  2be17a:	46c0      	nop			(mov r8, r8)
  2be17c:	003b5a70 	.word	0x003b5a70
  2be180:	00000554 	.word	0x00000554
