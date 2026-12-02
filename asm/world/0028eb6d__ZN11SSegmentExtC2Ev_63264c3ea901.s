/* _ZN11SSegmentExtC2Ev
 * SSegmentExt::SSegmentExt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62458
 * Address: 0x0028eb6d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SSegmentExt; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62458
 * Status: analysis listing
 */

0028eb6c <_ZN11SSegmentExtC2Ev>:
  28eb6c:	2200      	movs	r2, #0
  28eb6e:	4b07      	ldr	r3, [pc, #28]	(28eb8c <_ZN11SSegmentExtC2Ev+0x20>)
  28eb70:	8002      	strh	r2, [r0, #0]
  28eb72:	8042      	strh	r2, [r0, #2]
  28eb74:	6042      	str	r2, [r0, #4]
  28eb76:	6082      	str	r2, [r0, #8]
  28eb78:	60c2      	str	r2, [r0, #12]
  28eb7a:	6102      	str	r2, [r0, #16]
  28eb7c:	6142      	str	r2, [r0, #20]
  28eb7e:	4a04      	ldr	r2, [pc, #16]	(28eb90 <_ZN11SSegmentExtC2Ev+0x24>)
  28eb80:	447b      	add	r3, pc
  28eb82:	589b      	ldr	r3, [r3, r2]
  28eb84:	681a      	ldr	r2, [r3, #0]
  28eb86:	3201      	adds	r2, #1
  28eb88:	601a      	str	r2, [r3, #0]
  28eb8a:	4770      	bx	lr
  28eb8c:	003e5004 	.word	0x003e5004
  28eb90:	00003564 	.word	0x00003564
