/* _ZN13VirtualButton19processTouchReleaseEv
 * VirtualButton::processTouchRelease()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64528
 * Address: 0x002bfa8d  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:VirtualButton
 * Source file candidate: VirtualButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64528
 * Status: analysis listing
 */

002bfa8c <_ZN13VirtualButton19processTouchReleaseEv>:
  2bfa8c:	b570      	push	{r4, r5, r6, lr}
  2bfa8e:	68c2      	ldr	r2, [r0, #12]
  2bfa90:	4b1c      	ldr	r3, [pc, #112]	(2bfb04 <_ZN13VirtualButton19processTouchReleaseEv+0x78>)
  2bfa92:	2503      	movs	r5, #3
  2bfa94:	4015      	ands	r5, r2
  2bfa96:	447b      	add	r3, pc
  2bfa98:	b088      	sub	sp, #32
  2bfa9a:	1c04      	adds	r4, r0, #0
  2bfa9c:	2d03      	cmp	r5, #3
  2bfa9e:	d114      	bne.n	2bfaca <_ZN13VirtualButton19processTouchReleaseEv+0x3e>
  2bfaa0:	2228      	movs	r2, #40
  2bfaa2:	5c82      	ldrb	r2, [r0, r2]
  2bfaa4:	2a00      	cmp	r2, #0
  2bfaa6:	d01b      	beq.n	2bfae0 <_ZN13VirtualButton19processTouchReleaseEv+0x54>
  2bfaa8:	4a17      	ldr	r2, [pc, #92]	(2bfb08 <_ZN13VirtualButton19processTouchReleaseEv+0x7c>)
  2bfaaa:	a904      	add	r1, sp, #16
  2bfaac:	6da5      	ldr	r5, [r4, #88]
  2bfaae:	589a      	ldr	r2, [r3, r2]
  2bfab0:	60cd      	str	r5, [r1, #12]
  2bfab2:	6810      	ldr	r0, [r2, #0]
  2bfab4:	220d      	movs	r2, #13
  2bfab6:	604a      	str	r2, [r1, #4]
  2bfab8:	4a14      	ldr	r2, [pc, #80]	(2bfb0c <_ZN13VirtualButton19processTouchReleaseEv+0x80>)
  2bfaba:	589a      	ldr	r2, [r3, r2]
  2bfabc:	2302      	movs	r3, #2
  2bfabe:	608b      	str	r3, [r1, #8]
  2bfac0:	3208      	adds	r2, #8
  2bfac2:	9204      	str	r2, [sp, #16]
  2bfac4:	f0b1 fa9a 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  2bfac8:	68e2      	ldr	r2, [r4, #12]
  2bfaca:	07d3      	lsls	r3, r2, #31
  2bfacc:	d506      	bpl.n	2bfadc <_ZN13VirtualButton19processTouchReleaseEv+0x50>
  2bface:	2302      	movs	r3, #2
  2bfad0:	439a      	bics	r2, r3
  2bfad2:	2300      	movs	r3, #0
  2bfad4:	6423      	str	r3, [r4, #64]
  2bfad6:	23ff      	movs	r3, #255
  2bfad8:	60e2      	str	r2, [r4, #12]
  2bfada:	6563      	str	r3, [r4, #84]
  2bfadc:	b008      	add	sp, #32
  2bfade:	bd70      	pop	{r4, r5, r6, pc}
  2bfae0:	4a09      	ldr	r2, [pc, #36]	(2bfb08 <_ZN13VirtualButton19processTouchReleaseEv+0x7c>)
  2bfae2:	6da6      	ldr	r6, [r4, #88]
  2bfae4:	4669      	mov	r1, sp
  2bfae6:	589a      	ldr	r2, [r3, r2]
  2bfae8:	9502      	str	r5, [sp, #8]
  2bfaea:	9603      	str	r6, [sp, #12]
  2bfaec:	6810      	ldr	r0, [r2, #0]
  2bfaee:	220d      	movs	r2, #13
  2bfaf0:	9201      	str	r2, [sp, #4]
  2bfaf2:	4a06      	ldr	r2, [pc, #24]	(2bfb0c <_ZN13VirtualButton19processTouchReleaseEv+0x80>)
  2bfaf4:	589a      	ldr	r2, [r3, r2]
  2bfaf6:	3208      	adds	r2, #8
  2bfaf8:	9200      	str	r2, [sp, #0]
  2bfafa:	f0b1 fa7f 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  2bfafe:	68e2      	ldr	r2, [r4, #12]
  2bfb00:	e7e3      	b.n	2bfaca <_ZN13VirtualButton19processTouchReleaseEv+0x3e>
  2bfb02:	46c0      	nop			(mov r8, r8)
  2bfb04:	003b40ee 	.word	0x003b40ee
  2bfb08:	00000504 	.word	0x00000504
  2bfb0c:	00001724 	.word	0x00001724
