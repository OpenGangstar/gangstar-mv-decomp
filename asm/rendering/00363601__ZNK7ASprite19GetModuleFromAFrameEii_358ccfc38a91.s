/* _ZNK7ASprite19GetModuleFromAFrameEii
 * ASprite::GetModuleFromAFrame(int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67196
 * Address: 0x00363601  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67196
 * Status: analysis listing
 */

00363600 <_ZNK7ASprite19GetModuleFromAFrameEii>:
  363600:	b510      	push	{r4, lr}
  363602:	6843      	ldr	r3, [r0, #4]
  363604:	00cc      	lsls	r4, r1, #3
  363606:	1a61      	subs	r1, r4, r1
  363608:	6a98      	ldr	r0, [r3, #40]
  36360a:	0089      	lsls	r1, r1, #2
  36360c:	1859      	adds	r1, r3, r1
  36360e:	1809      	adds	r1, r1, r0
  363610:	7d08      	ldrb	r0, [r1, #20]
  363612:	7d49      	ldrb	r1, [r1, #21]
  363614:	0209      	lsls	r1, r1, #8
  363616:	4301      	orrs	r1, r0
  363618:	0409      	lsls	r1, r1, #16
  36361a:	1409      	asrs	r1, r1, #16
  36361c:	1852      	adds	r2, r2, r1
  36361e:	6ad9      	ldr	r1, [r3, #44]
  363620:	00d2      	lsls	r2, r2, #3
  363622:	189b      	adds	r3, r3, r2
  363624:	5c5a      	ldrb	r2, [r3, r1]
  363626:	185b      	adds	r3, r3, r1
  363628:	7858      	ldrb	r0, [r3, #1]
  36362a:	0200      	lsls	r0, r0, #8
  36362c:	4310      	orrs	r0, r2
  36362e:	bd10      	pop	{r4, pc}
