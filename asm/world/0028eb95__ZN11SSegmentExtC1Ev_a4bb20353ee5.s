/* _ZN11SSegmentExtC1Ev
 * SSegmentExt::SSegmentExt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65981
 * Address: 0x0028eb95  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SSegmentExt; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65981
 * Status: analysis listing
 */

0028eb94 <_ZN11SSegmentExtC1Ev>:
  28eb94:	2200      	movs	r2, #0
  28eb96:	4b07      	ldr	r3, [pc, #28]	(28ebb4 <_ZN11SSegmentExtC1Ev+0x20>)
  28eb98:	8002      	strh	r2, [r0, #0]
  28eb9a:	8042      	strh	r2, [r0, #2]
  28eb9c:	6042      	str	r2, [r0, #4]
  28eb9e:	6082      	str	r2, [r0, #8]
  28eba0:	60c2      	str	r2, [r0, #12]
  28eba2:	6102      	str	r2, [r0, #16]
  28eba4:	6142      	str	r2, [r0, #20]
  28eba6:	4a04      	ldr	r2, [pc, #16]	(28ebb8 <_ZN11SSegmentExtC1Ev+0x24>)
  28eba8:	447b      	add	r3, pc
  28ebaa:	589b      	ldr	r3, [r3, r2]
  28ebac:	681a      	ldr	r2, [r3, #0]
  28ebae:	3201      	adds	r2, #1
  28ebb0:	601a      	str	r2, [r3, #0]
  28ebb2:	4770      	bx	lr
  28ebb4:	003e4fdc 	.word	0x003e4fdc
  28ebb8:	00003564 	.word	0x00003564
