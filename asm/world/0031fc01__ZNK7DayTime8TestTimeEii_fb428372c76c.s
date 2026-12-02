/* _ZNK7DayTime8TestTimeEii
 * DayTime::TestTime(int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51650
 * Address: 0x0031fc01  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51650
 * Status: analysis listing
 */

0031fc00 <_ZNK7DayTime8TestTimeEii>:
  31fc00:	b570      	push	{r4, r5, r6, lr}
  31fc02:	1c0e      	adds	r6, r1, #0
  31fc04:	1c05      	adds	r5, r0, #0
  31fc06:	213c      	movs	r1, #60
  31fc08:	1c10      	adds	r0, r2, #0
  31fc0a:	1c14      	adds	r4, r2, #0
  31fc0c:	f75e edf6 	blx	27e7fc <_stack+0x1fe7fc>
  31fc10:	2118      	movs	r1, #24
  31fc12:	1980      	adds	r0, r0, r6
  31fc14:	f75f e88c 	blx	27ed30 <_stack+0x1fed30>
  31fc18:	4e11      	ldr	r6, [pc, #68]	(31fc60 <_ZNK7DayTime8TestTimeEii+0x60>)
  31fc1a:	1c20      	adds	r0, r4, #0
  31fc1c:	434e      	muls	r6, r1
  31fc1e:	213c      	movs	r1, #60
  31fc20:	f75f e886 	blx	27ed30 <_stack+0x1fed30>
  31fc24:	4b0f      	ldr	r3, [pc, #60]	(31fc64 <_ZNK7DayTime8TestTimeEii+0x64>)
  31fc26:	696a      	ldr	r2, [r5, #20]
  31fc28:	4359      	muls	r1, r3
  31fc2a:	1876      	adds	r6, r6, r1
  31fc2c:	17f3      	asrs	r3, r6, #31
  31fc2e:	429a      	cmp	r2, r3
  31fc30:	dc0b      	bgt.n	31fc4a <_ZNK7DayTime8TestTimeEii+0x4a>
  31fc32:	429a      	cmp	r2, r3
  31fc34:	d006      	beq.n	31fc44 <_ZNK7DayTime8TestTimeEii+0x44>
  31fc36:	68ea      	ldr	r2, [r5, #12]
  31fc38:	2000      	movs	r0, #0
  31fc3a:	429a      	cmp	r2, r3
  31fc3c:	da07      	bge.n	31fc4e <_ZNK7DayTime8TestTimeEii+0x4e>
  31fc3e:	0600      	lsls	r0, r0, #24
  31fc40:	0e00      	lsrs	r0, r0, #24
  31fc42:	bd70      	pop	{r4, r5, r6, pc}
  31fc44:	692a      	ldr	r2, [r5, #16]
  31fc46:	42b2      	cmp	r2, r6
  31fc48:	d9f5      	bls.n	31fc36 <_ZNK7DayTime8TestTimeEii+0x36>
  31fc4a:	2000      	movs	r0, #0
  31fc4c:	e7f9      	b.n	31fc42 <_ZNK7DayTime8TestTimeEii+0x42>
  31fc4e:	429a      	cmp	r2, r3
  31fc50:	d001      	beq.n	31fc56 <_ZNK7DayTime8TestTimeEii+0x56>
  31fc52:	2001      	movs	r0, #1
  31fc54:	e7f3      	b.n	31fc3e <_ZNK7DayTime8TestTimeEii+0x3e>
  31fc56:	68ab      	ldr	r3, [r5, #8]
  31fc58:	42b3      	cmp	r3, r6
  31fc5a:	d3f0      	bcc.n	31fc3e <_ZNK7DayTime8TestTimeEii+0x3e>
  31fc5c:	2001      	movs	r0, #1
  31fc5e:	e7ee      	b.n	31fc3e <_ZNK7DayTime8TestTimeEii+0x3e>
  31fc60:	0036ee80 	.word	0x0036ee80
  31fc64:	0000ea60 	.word	0x0000ea60
