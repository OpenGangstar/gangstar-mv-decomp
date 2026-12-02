/* _ZN5Radio4showEv
 * Radio::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66632
 * Address: 0x002bce31  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: Radio.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66632
 * Status: analysis listing
 */

002bce30 <_ZN5Radio4showEv>:
  2bce30:	b570      	push	{r4, r5, r6, lr}
  2bce32:	68c2      	ldr	r2, [r0, #12]
  2bce34:	2301      	movs	r3, #1
  2bce36:	1c04      	adds	r4, r0, #0
  2bce38:	4313      	orrs	r3, r2
  2bce3a:	60c3      	str	r3, [r0, #12]
  2bce3c:	f7c8 f8ae 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2bce40:	238c      	movs	r3, #140
  2bce42:	009b      	lsls	r3, r3, #2
  2bce44:	58c3      	ldr	r3, [r0, r3]
  2bce46:	069a      	lsls	r2, r3, #26
  2bce48:	d504      	bpl.n	2bce54 <_ZN5Radio4showEv+0x24>
  2bce4a:	6de0      	ldr	r0, [r4, #92]
  2bce4c:	6f21      	ldr	r1, [r4, #112]
  2bce4e:	f0a6 f94d 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2bce52:	bd70      	pop	{r4, r5, r6, pc}
  2bce54:	6de5      	ldr	r5, [r4, #92]
  2bce56:	6e24      	ldr	r4, [r4, #96]
  2bce58:	f7c8 f8a0 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2bce5c:	238b      	movs	r3, #139
  2bce5e:	009b      	lsls	r3, r3, #2
  2bce60:	58c1      	ldr	r1, [r0, r3]
  2bce62:	1c28      	adds	r0, r5, #0
  2bce64:	1861      	adds	r1, r4, r1
  2bce66:	f0a6 f941 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2bce6a:	e7f2      	b.n	2bce52 <_ZN5Radio4showEv+0x22>
