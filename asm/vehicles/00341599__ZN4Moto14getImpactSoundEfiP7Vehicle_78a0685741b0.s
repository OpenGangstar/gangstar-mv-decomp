/* _ZN4Moto14getImpactSoundEfiP7Vehicle
 * Moto::getImpactSound(float, int, Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61085
 * Address: 0x00341599  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61085
 * Status: analysis listing
 */

00341598 <_ZN4Moto14getImpactSoundEfiP7Vehicle>:
  341598:	b570      	push	{r4, r5, r6, lr}
  34159a:	4c10      	ldr	r4, [pc, #64]	(3415dc <_ZN4Moto14getImpactSoundEfiP7Vehicle+0x44>)
  34159c:	1c05      	adds	r5, r0, #0
  34159e:	447c      	add	r4, pc
  3415a0:	2b00      	cmp	r3, #0
  3415a2:	d011      	beq.n	3415c8 <_ZN4Moto14getImpactSoundEfiP7Vehicle+0x30>
  3415a4:	1c08      	adds	r0, r1, #0
  3415a6:	490e      	ldr	r1, [pc, #56]	(3415e0 <_ZN4Moto14getImpactSoundEfiP7Vehicle+0x48>)
  3415a8:	f73d e946 	blx	27e838 <_stack+0x1fe838>
  3415ac:	2800      	cmp	r0, #0
  3415ae:	d105      	bne.n	3415bc <_ZN4Moto14getImpactSoundEfiP7Vehicle+0x24>
  3415b0:	682a      	ldr	r2, [r5, #0]
  3415b2:	23d4      	movs	r3, #212
  3415b4:	1c28      	adds	r0, r5, #0
  3415b6:	58d3      	ldr	r3, [r2, r3]
  3415b8:	4798      	blx	r3
  3415ba:	bd70      	pop	{r4, r5, r6, pc}
  3415bc:	682a      	ldr	r2, [r5, #0]
  3415be:	23d8      	movs	r3, #216
  3415c0:	1c28      	adds	r0, r5, #0
  3415c2:	58d3      	ldr	r3, [r2, r3]
  3415c4:	4798      	blx	r3
  3415c6:	e7f8      	b.n	3415ba <_ZN4Moto14getImpactSoundEfiP7Vehicle+0x22>
  3415c8:	f73d edfe 	blx	27f1c8 <_stack+0x1ff1c8>
  3415cc:	4b05      	ldr	r3, [pc, #20]	(3415e4 <_ZN4Moto14getImpactSoundEfiP7Vehicle+0x4c>)
  3415ce:	2103      	movs	r1, #3
  3415d0:	58e4      	ldr	r4, [r4, r3]
  3415d2:	f73d ebae 	blx	27ed30 <_stack+0x1fed30>
  3415d6:	0089      	lsls	r1, r1, #2
  3415d8:	5908      	ldr	r0, [r1, r4]
  3415da:	e7ee      	b.n	3415ba <_ZN4Moto14getImpactSoundEfiP7Vehicle+0x22>
  3415dc:	003325e6 	.word	0x003325e6
  3415e0:	41f00000 	.word	0x41f00000
  3415e4:	00001a70 	.word	0x00001a70
