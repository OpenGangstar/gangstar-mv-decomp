/* _ZN10Checkpoint11SetPositionERKN6glitch4core8vector3dIfEE
 * Checkpoint::SetPosition(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54139
 * Address: 0x0031dc79  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: Checkpoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54139
 * Status: analysis listing
 */

0031dc78 <_ZN10Checkpoint11SetPositionERKN6glitch4core8vector3dIfEE>:
  31dc78:	b570      	push	{r4, r5, r6, lr}
  31dc7a:	1c04      	adds	r4, r0, #0
  31dc7c:	1c0d      	adds	r5, r1, #0
  31dc7e:	f011 ff39 	bl	32faf4 <_ZN14Transformation11SetPositionERKN6glitch4core8vector3dIfEE>
  31dc82:	6924      	ldr	r4, [r4, #16]
  31dc84:	2c00      	cmp	r4, #0
  31dc86:	d00b      	beq.n	31dca0 <_ZN10Checkpoint11SetPositionERKN6glitch4core8vector3dIfEE+0x28>
  31dc88:	6822      	ldr	r2, [r4, #0]
  31dc8a:	23a4      	movs	r3, #164
  31dc8c:	1c20      	adds	r0, r4, #0
  31dc8e:	58d3      	ldr	r3, [r2, r3]
  31dc90:	1c29      	adds	r1, r5, #0
  31dc92:	4798      	blx	r3
  31dc94:	6822      	ldr	r2, [r4, #0]
  31dc96:	23b8      	movs	r3, #184
  31dc98:	1c20      	adds	r0, r4, #0
  31dc9a:	58d3      	ldr	r3, [r2, r3]
  31dc9c:	2100      	movs	r1, #0
  31dc9e:	4798      	blx	r3
  31dca0:	bd70      	pop	{r4, r5, r6, pc}
