/* _ZNK7Vehicle18GetMeshBoundingBoxEPKN6glitch5scene10ISceneNodeE
 * Vehicle::GetMeshBoundingBox(glitch::scene::ISceneNode const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70819
 * Address: 0x00345ac5  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70819
 * Status: analysis listing
 */

00345ac4 <_ZNK7Vehicle18GetMeshBoundingBoxEPKN6glitch5scene10ISceneNodeE>:
  345ac4:	b5f0      	push	{r4, r5, r6, r7, lr}
  345ac6:	4647      	mov	r7, r8
  345ac8:	b480      	push	{r7}
  345aca:	4e10      	ldr	r6, [pc, #64]	(345b0c <_ZNK7Vehicle18GetMeshBoundingBoxEPKN6glitch5scene10ISceneNodeE+0x48>)
  345acc:	4f10      	ldr	r7, [pc, #64]	(345b10 <_ZNK7Vehicle18GetMeshBoundingBoxEPKN6glitch5scene10ISceneNodeE+0x4c>)
  345ace:	22f4      	movs	r2, #244
  345ad0:	1c0c      	adds	r4, r1, #0
  345ad2:	25bc      	movs	r5, #188
  345ad4:	4690      	mov	r8, r2
  345ad6:	6823      	ldr	r3, [r4, #0]
  345ad8:	1c20      	adds	r0, r4, #0
  345ada:	595b      	ldr	r3, [r3, r5]
  345adc:	4798      	blx	r3
  345ade:	42b0      	cmp	r0, r6
  345ae0:	d106      	bne.n	345af0 <_ZNK7Vehicle18GetMeshBoundingBoxEPKN6glitch5scene10ISceneNodeE+0x2c>
  345ae2:	6823      	ldr	r3, [r4, #0]
  345ae4:	1c20      	adds	r0, r4, #0
  345ae6:	6b5b      	ldr	r3, [r3, #52]
  345ae8:	4798      	blx	r3
  345aea:	bc04      	pop	{r2}
  345aec:	4690      	mov	r8, r2
  345aee:	bdf0      	pop	{r4, r5, r6, r7, pc}
  345af0:	6823      	ldr	r3, [r4, #0]
  345af2:	1c20      	adds	r0, r4, #0
  345af4:	595b      	ldr	r3, [r3, r5]
  345af6:	4798      	blx	r3
  345af8:	42b8      	cmp	r0, r7
  345afa:	d0f2      	beq.n	345ae2 <_ZNK7Vehicle18GetMeshBoundingBoxEPKN6glitch5scene10ISceneNodeE+0x1e>
  345afc:	4642      	mov	r2, r8
  345afe:	58a3      	ldr	r3, [r4, r2]
  345b00:	2400      	movs	r4, #0
  345b02:	2b00      	cmp	r3, #0
  345b04:	d0e7      	beq.n	345ad6 <_ZNK7Vehicle18GetMeshBoundingBoxEPKN6glitch5scene10ISceneNodeE+0x12>
  345b06:	1f1c      	subs	r4, r3, #4
  345b08:	e7e5      	b.n	345ad6 <_ZNK7Vehicle18GetMeshBoundingBoxEPKN6glitch5scene10ISceneNodeE+0x12>
  345b0a:	46c0      	nop			(mov r8, r8)
  345b0c:	6d656164 	.word	0x6d656164
  345b10:	73656164 	.word	0x73656164
