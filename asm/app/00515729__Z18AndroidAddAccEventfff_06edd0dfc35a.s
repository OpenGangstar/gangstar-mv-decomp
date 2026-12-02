/* _Z18AndroidAddAccEventfff
 * AndroidAddAccEvent(float, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51786
 * Address: 0x00515729  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:AndroidAddAccEvent
 * Source file candidate: app.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51786
 * Status: analysis listing
 */

00515728 <_Z18AndroidAddAccEventfff>:
  515728:	b5f0      	push	{r4, r5, r6, r7, lr}
  51572a:	4647      	mov	r7, r8
  51572c:	b480      	push	{r7}
  51572e:	4c12      	ldr	r4, [pc, #72]	(515778 <_Z18AndroidAddAccEventfff+0x50>)
  515730:	1c06      	adds	r6, r0, #0
  515732:	1c0d      	adds	r5, r1, #0
  515734:	447c      	add	r4, pc
  515736:	1c17      	adds	r7, r2, #0
  515738:	f7ff fc66 	bl	515008 <_ZN3glf10GetGlobalsEv>
  51573c:	2800      	cmp	r0, #0
  51573e:	d00b      	beq.n	515758 <_Z18AndroidAddAccEventfff+0x30>
  515740:	f7ff fc62 	bl	515008 <_ZN3glf10GetGlobalsEv>
  515744:	4b0d      	ldr	r3, [pc, #52]	(51577c <_Z18AndroidAddAccEventfff+0x54>)
  515746:	50c6      	str	r6, [r0, r3]
  515748:	3304      	adds	r3, #4
  51574a:	50c5      	str	r5, [r0, r3]
  51574c:	23ba      	movs	r3, #186
  51574e:	011b      	lsls	r3, r3, #4
  515750:	50c7      	str	r7, [r0, r3]
  515752:	bc04      	pop	{r2}
  515754:	4690      	mov	r8, r2
  515756:	bdf0      	pop	{r4, r5, r6, r7, pc}
  515758:	4809      	ldr	r0, [pc, #36]	(515780 <_Z18AndroidAddAccEventfff+0x58>)
  51575a:	f56b ffe3 	bl	281724 <_Znwj>
  51575e:	4680      	mov	r8, r0
  515760:	f7ff ffac 	bl	5156bc <_ZN3glf15SpecificGlobalsC2Ev>
  515764:	4b07      	ldr	r3, [pc, #28]	(515784 <_Z18AndroidAddAccEventfff+0x5c>)
  515766:	4642      	mov	r2, r8
  515768:	58e3      	ldr	r3, [r4, r3]
  51576a:	3308      	adds	r3, #8
  51576c:	6013      	str	r3, [r2, #0]
  51576e:	4b06      	ldr	r3, [pc, #24]	(515788 <_Z18AndroidAddAccEventfff+0x60>)
  515770:	58e3      	ldr	r3, [r4, r3]
  515772:	601a      	str	r2, [r3, #0]
  515774:	e7e4      	b.n	515740 <_Z18AndroidAddAccEventfff+0x18>
  515776:	46c0      	nop			(mov r8, r8)
  515778:	0015e450 	.word	0x0015e450
  51577c:	00000b98 	.word	0x00000b98
  515780:	00000ba4 	.word	0x00000ba4
  515784:	00002668 	.word	0x00002668
  515788:	00000cb0 	.word	0x00000cb0
