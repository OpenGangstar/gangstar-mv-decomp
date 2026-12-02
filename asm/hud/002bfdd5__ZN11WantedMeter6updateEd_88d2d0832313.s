/* _ZN11WantedMeter6updateEd
 * WantedMeter::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65624
 * Address: 0x002bfdd5  Size: 0x46
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedMeter
 * Source file candidate: WantedMeter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65624
 * Status: analysis listing
 */

002bfdd4 <_ZN11WantedMeter6updateEd>:
  2bfdd4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bfdd6:	b083      	sub	sp, #12
  2bfdd8:	9200      	str	r2, [sp, #0]
  2bfdda:	9301      	str	r3, [sp, #4]
  2bfddc:	68c3      	ldr	r3, [r0, #12]
  2bfdde:	07da      	lsls	r2, r3, #31
  2bfde0:	d517      	bpl.n	2bfe12 <_ZN11WantedMeter6updateEd+0x3e>
  2bfde2:	2370      	movs	r3, #112
  2bfde4:	5cc3      	ldrb	r3, [r0, r3]
  2bfde6:	6b07      	ldr	r7, [r0, #48]
  2bfde8:	2b00      	cmp	r3, #0
  2bfdea:	d114      	bne.n	2bfe16 <_ZN11WantedMeter6updateEd+0x42>
  2bfdec:	1c05      	adds	r5, r0, #0
  2bfdee:	3558      	adds	r5, #88
  2bfdf0:	2400      	movs	r4, #0
  2bfdf2:	6828      	ldr	r0, [r5, #0]
  2bfdf4:	19e1      	adds	r1, r4, r7
  2bfdf6:	f0a3 f979 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2bfdfa:	9800      	ldr	r0, [sp, #0]
  2bfdfc:	9901      	ldr	r1, [sp, #4]
  2bfdfe:	f7be eed2 	blx	27eba4 <_stack+0x1feba4>
  2bfe02:	cd40      	ldmia	r5!, {r6}
  2bfe04:	1c01      	adds	r1, r0, #0
  2bfe06:	3401      	adds	r4, #1
  2bfe08:	1c30      	adds	r0, r6, #0
  2bfe0a:	f0a3 fa47 	bl	36329c <_ZN10AnimObject11UpdateFrameEf>
  2bfe0e:	2c05      	cmp	r4, #5
  2bfe10:	d1ef      	bne.n	2bfdf2 <_ZN11WantedMeter6updateEd+0x1e>
  2bfe12:	b003      	add	sp, #12
  2bfe14:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bfe16:	3705      	adds	r7, #5
  2bfe18:	e7e8      	b.n	2bfdec <_ZN11WantedMeter6updateEd+0x18>
