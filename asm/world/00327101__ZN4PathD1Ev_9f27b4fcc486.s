/* _ZN4PathD1Ev
 * Path::~Path()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67966
 * Address: 0x00327101  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: Path.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67966
 * Status: analysis listing
 */

00327100 <_ZN4PathD1Ev>:
  327100:	b510      	push	{r4, lr}
  327102:	4b17      	ldr	r3, [pc, #92]	(327160 <_ZN4PathD1Ev+0x60>)
  327104:	4a17      	ldr	r2, [pc, #92]	(327164 <_ZN4PathD1Ev+0x64>)
  327106:	1c04      	adds	r4, r0, #0
  327108:	447b      	add	r3, pc
  32710a:	589a      	ldr	r2, [r3, r2]
  32710c:	6ee3      	ldr	r3, [r4, #108]
  32710e:	3208      	adds	r2, #8
  327110:	6002      	str	r2, [r0, #0]
  327112:	6e80      	ldr	r0, [r0, #104]
  327114:	4298      	cmp	r0, r3
  327116:	d000      	beq.n	32711a <_ZN4PathD1Ev+0x1a>
  327118:	66e0      	str	r0, [r4, #108]
  32711a:	6f63      	ldr	r3, [r4, #116]
  32711c:	2b00      	cmp	r3, #0
  32711e:	d004      	beq.n	32712a <_ZN4PathD1Ev+0x2a>
  327120:	1c18      	adds	r0, r3, #0
  327122:	2100      	movs	r1, #0
  327124:	f75a f948 	bl	2813b8 <_Z10CustomFreePvi>
  327128:	6ea0      	ldr	r0, [r4, #104]
  32712a:	6ee3      	ldr	r3, [r4, #108]
  32712c:	4283      	cmp	r3, r0
  32712e:	d00c      	beq.n	32714a <_ZN4PathD1Ev+0x4a>
  327130:	1c19      	adds	r1, r3, #0
  327132:	4a0d      	ldr	r2, [pc, #52]	(327168 <_ZN4PathD1Ev+0x68>)
  327134:	390c      	subs	r1, #12
  327136:	1a09      	subs	r1, r1, r0
  327138:	0889      	lsrs	r1, r1, #2
  32713a:	4351      	muls	r1, r2
  32713c:	4a0b      	ldr	r2, [pc, #44]	(32716c <_ZN4PathD1Ev+0x6c>)
  32713e:	4011      	ands	r1, r2
  327140:	220c      	movs	r2, #12
  327142:	4252      	negs	r2, r2
  327144:	434a      	muls	r2, r1
  327146:	3a0c      	subs	r2, #12
  327148:	189b      	adds	r3, r3, r2
  32714a:	2b00      	cmp	r3, #0
  32714c:	d002      	beq.n	327154 <_ZN4PathD1Ev+0x54>
  32714e:	2100      	movs	r1, #0
  327150:	f75a f932 	bl	2813b8 <_Z10CustomFreePvi>
  327154:	1c20      	adds	r0, r4, #0
  327156:	f008 fd97 	bl	32fc88 <_ZN14TransformationD2Ev>
  32715a:	1c20      	adds	r0, r4, #0
  32715c:	bd10      	pop	{r4, pc}
  32715e:	46c0      	nop			(mov r8, r8)
  327160:	0034ca7c 	.word	0x0034ca7c
  327164:	0000051c 	.word	0x0000051c
  327168:	2aaaaaab 	.word	0x2aaaaaab
  32716c:	3fffffff 	.word	0x3fffffff
