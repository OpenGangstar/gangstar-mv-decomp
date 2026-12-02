/* _ZN14Transformation13grabSceneNodeEiPPPv
 * Transformation::grabSceneNode(int, void***)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47042
 * Address: 0x0032fc09  Size: 0x4a
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: Transformation.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47042
 * Status: analysis listing
 */

0032fc08 <_ZN14Transformation13grabSceneNodeEiPPPv>:
  32fc08:	b5f0      	push	{r4, r5, r6, r7, lr}
  32fc0a:	b085      	sub	sp, #20
  32fc0c:	1c05      	adds	r5, r0, #0
  32fc0e:	f771 ff63 	bl	2a1ad8 <_ZN11LevelObject13grabSceneNodeEiPPPv>
  32fc12:	692c      	ldr	r4, [r5, #16]
  32fc14:	23a4      	movs	r3, #164
  32fc16:	ae01      	add	r6, sp, #4
  32fc18:	6822      	ldr	r2, [r4, #0]
  32fc1a:	1c29      	adds	r1, r5, #0
  32fc1c:	1c30      	adds	r0, r6, #0
  32fc1e:	58d7      	ldr	r7, [r2, r3]
  32fc20:	682b      	ldr	r3, [r5, #0]
  32fc22:	6ddb      	ldr	r3, [r3, #92]
  32fc24:	4798      	blx	r3
  32fc26:	1c31      	adds	r1, r6, #0
  32fc28:	1c20      	adds	r0, r4, #0
  32fc2a:	47b8      	blx	r7
  32fc2c:	6822      	ldr	r2, [r4, #0]
  32fc2e:	239c      	movs	r3, #156
  32fc30:	1c28      	adds	r0, r5, #0
  32fc32:	58d6      	ldr	r6, [r2, r3]
  32fc34:	682b      	ldr	r3, [r5, #0]
  32fc36:	6e1b      	ldr	r3, [r3, #96]
  32fc38:	4798      	blx	r3
  32fc3a:	1c01      	adds	r1, r0, #0
  32fc3c:	1c20      	adds	r0, r4, #0
  32fc3e:	47b0      	blx	r6
  32fc40:	6822      	ldr	r2, [r4, #0]
  32fc42:	23b8      	movs	r3, #184
  32fc44:	1c20      	adds	r0, r4, #0
  32fc46:	58d3      	ldr	r3, [r2, r3]
  32fc48:	2100      	movs	r1, #0
  32fc4a:	4798      	blx	r3
  32fc4c:	b005      	add	sp, #20
  32fc4e:	1c20      	adds	r0, r4, #0
  32fc50:	bdf0      	pop	{r4, r5, r6, r7, pc}
