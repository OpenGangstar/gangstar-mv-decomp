/* _ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEi
 * Character::setDestination(glitch::core::vector3d<float> const&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68964
 * Address: 0x0030c671  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68964
 * Status: analysis listing
 */

0030c670 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEi>:
  30c670:	b510      	push	{r4, lr}
  30c672:	238a      	movs	r3, #138
  30c674:	00db      	lsls	r3, r3, #3
  30c676:	2401      	movs	r4, #1
  30c678:	54c4      	strb	r4, [r0, r3]
  30c67a:	680c      	ldr	r4, [r1, #0]
  30c67c:	4b08      	ldr	r3, [pc, #32]	(30c6a0 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEi+0x30>)
  30c67e:	50c4      	str	r4, [r0, r3]
  30c680:	684c      	ldr	r4, [r1, #4]
  30c682:	23a3      	movs	r3, #163
  30c684:	00db      	lsls	r3, r3, #3
  30c686:	6889      	ldr	r1, [r1, #8]
  30c688:	50c4      	str	r4, [r0, r3]
  30c68a:	4b06      	ldr	r3, [pc, #24]	(30c6a4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEi+0x34>)
  30c68c:	50c1      	str	r1, [r0, r3]
  30c68e:	1c13      	adds	r3, r2, #0
  30c690:	435a      	muls	r2, r3
  30c692:	4b05      	ldr	r3, [pc, #20]	(30c6a8 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEi+0x38>)
  30c694:	50c2      	str	r2, [r0, r3]
  30c696:	23c9      	movs	r3, #201
  30c698:	00db      	lsls	r3, r3, #3
  30c69a:	2200      	movs	r2, #0
  30c69c:	54c2      	strb	r2, [r0, r3]
  30c69e:	bd10      	pop	{r4, pc}
  30c6a0:	00000514 	.word	0x00000514
  30c6a4:	0000051c 	.word	0x0000051c
  30c6a8:	0000053c 	.word	0x0000053c
