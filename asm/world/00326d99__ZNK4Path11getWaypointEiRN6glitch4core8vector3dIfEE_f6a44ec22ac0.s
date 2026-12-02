/* _ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE
 * Path::getWaypoint(int, glitch::core::vector3d<float>&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59056
 * Address: 0x00326d99  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: Path.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59056
 * Status: analysis listing
 */

00326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>:
  326d98:	b510      	push	{r4, lr}
  326d9a:	6e83      	ldr	r3, [r0, #104]
  326d9c:	6ec4      	ldr	r4, [r0, #108]
  326d9e:	4809      	ldr	r0, [pc, #36]	(326dc4 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE+0x2c>)
  326da0:	1ae4      	subs	r4, r4, r3
  326da2:	10a4      	asrs	r4, r4, #2
  326da4:	4344      	muls	r4, r0
  326da6:	2000      	movs	r0, #0
  326da8:	42a1      	cmp	r1, r4
  326daa:	d20a      	bcs.n	326dc2 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE+0x2a>
  326dac:	0048      	lsls	r0, r1, #1
  326dae:	1841      	adds	r1, r0, r1
  326db0:	0089      	lsls	r1, r1, #2
  326db2:	185b      	adds	r3, r3, r1
  326db4:	6819      	ldr	r1, [r3, #0]
  326db6:	2001      	movs	r0, #1
  326db8:	6011      	str	r1, [r2, #0]
  326dba:	6859      	ldr	r1, [r3, #4]
  326dbc:	689b      	ldr	r3, [r3, #8]
  326dbe:	6051      	str	r1, [r2, #4]
  326dc0:	6093      	str	r3, [r2, #8]
  326dc2:	bd10      	pop	{r4, pc}
  326dc4:	aaaaaaab 	.word	0xaaaaaaab
