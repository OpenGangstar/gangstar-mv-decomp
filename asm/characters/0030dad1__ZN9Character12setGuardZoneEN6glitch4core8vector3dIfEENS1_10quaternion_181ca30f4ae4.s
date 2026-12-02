/* _ZN9Character12setGuardZoneEN6glitch4core8vector3dIfEENS1_10quaternionE
 * Character::setGuardZone(glitch::core::vector3d<float>, glitch::core::quaternion)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54265
 * Address: 0x0030dad1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54265
 * Status: analysis listing
 */

0030dad0 <_ZN9Character12setGuardZoneEN6glitch4core8vector3dIfEENS1_10quaternionE>:
  30dad0:	b082      	sub	sp, #8
  30dad2:	b510      	push	{r4, lr}
  30dad4:	9303      	str	r3, [sp, #12]
  30dad6:	23be      	movs	r3, #190
  30dad8:	00db      	lsls	r3, r3, #3
  30dada:	18c4      	adds	r4, r0, r3
  30dadc:	1c20      	adds	r0, r4, #0
  30dade:	9202      	str	r2, [sp, #8]
  30dae0:	f022 f808 	bl	32faf4 <_ZN14Transformation11SetPositionERKN6glitch4core8vector3dIfEE>
  30dae4:	1c20      	adds	r0, r4, #0
  30dae6:	a902      	add	r1, sp, #8
  30dae8:	f022 f80c 	bl	32fb04 <_ZN14Transformation11SetRotationERKN6glitch4core10quaternionE>
  30daec:	bc10      	pop	{r4}
  30daee:	bc08      	pop	{r3}
  30daf0:	b002      	add	sp, #8
  30daf2:	4718      	bx	r3
