/* _ZN9GS3DStuff12forceDespawnEP11LevelObject
 * GS3DStuff::forceDespawn(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51316
 * Address: 0x00290189  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51316
 * Status: analysis listing
 */

00290188 <_ZN9GS3DStuff12forceDespawnEP11LevelObject>:
  290188:	b510      	push	{r4, lr}
  29018a:	4b04      	ldr	r3, [pc, #16]	(29019c <_ZN9GS3DStuff12forceDespawnEP11LevelObject+0x14>)
  29018c:	4a04      	ldr	r2, [pc, #16]	(2901a0 <_ZN9GS3DStuff12forceDespawnEP11LevelObject+0x18>)
  29018e:	1c01      	adds	r1, r0, #0
  290190:	447b      	add	r3, pc
  290192:	589b      	ldr	r3, [r3, r2]
  290194:	6818      	ldr	r0, [r3, #0]
  290196:	f00d fbf1 	bl	29d97c <_ZN17GameObjectManager7despawnEP11LevelObject>
  29019a:	bd10      	pop	{r4, pc}
  29019c:	003e39f4 	.word	0x003e39f4
  2901a0:	00001b6c 	.word	0x00001b6c
