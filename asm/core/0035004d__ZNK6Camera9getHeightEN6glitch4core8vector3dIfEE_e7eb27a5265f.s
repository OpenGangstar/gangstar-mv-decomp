/* _ZNK6Camera9getHeightEN6glitch4core8vector3dIfEE
 * Camera::getHeight(glitch::core::vector3d<float>) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57031
 * Address: 0x0035004d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera
 * Source file candidate: Camera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57031
 * Status: analysis listing
 */

0035004c <_ZNK6Camera9getHeightEN6glitch4core8vector3dIfEE>:
  35004c:	b500      	push	{lr}
  35004e:	4b06      	ldr	r3, [pc, #24]	(350068 <_ZNK6Camera9getHeightEN6glitch4core8vector3dIfEE+0x1c>)
  350050:	4a06      	ldr	r2, [pc, #24]	(35006c <_ZNK6Camera9getHeightEN6glitch4core8vector3dIfEE+0x20>)
  350052:	b083      	sub	sp, #12
  350054:	447b      	add	r3, pc
  350056:	589b      	ldr	r3, [r3, r2]
  350058:	4a05      	ldr	r2, [pc, #20]	(350070 <_ZNK6Camera9getHeightEN6glitch4core8vector3dIfEE+0x24>)
  35005a:	6818      	ldr	r0, [r3, #0]
  35005c:	2300      	movs	r3, #0
  35005e:	9300      	str	r3, [sp, #0]
  350060:	f75e fce8 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  350064:	b003      	add	sp, #12
  350066:	bd00      	pop	{pc}
  350068:	00323b30 	.word	0x00323b30
  35006c:	00000a24 	.word	0x00000a24
  350070:	41200000 	.word	0x41200000
