/* _ZN14IFileStreamGlfD0Ev
 * IFileStreamGlf::~IFileStreamGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61328
 * Address: 0x00368f8d  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:IFileStreamGlf
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61328
 * Status: analysis listing
 */

00368f8c <_ZN14IFileStreamGlfD0Ev>:
  368f8c:	b570      	push	{r4, r5, r6, lr}
  368f8e:	4d0b      	ldr	r5, [pc, #44]	(368fbc <_ZN14IFileStreamGlfD0Ev+0x30>)
  368f90:	4b0b      	ldr	r3, [pc, #44]	(368fc0 <_ZN14IFileStreamGlfD0Ev+0x34>)
  368f92:	1c04      	adds	r4, r0, #0
  368f94:	447d      	add	r5, pc
  368f96:	58eb      	ldr	r3, [r5, r3]
  368f98:	3308      	adds	r3, #8
  368f9a:	6003      	str	r3, [r0, #0]
  368f9c:	6840      	ldr	r0, [r0, #4]
  368f9e:	2800      	cmp	r0, #0
  368fa0:	d003      	beq.n	368faa <_ZN14IFileStreamGlfD0Ev+0x1e>
  368fa2:	f719 f8a3 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  368fa6:	2300      	movs	r3, #0
  368fa8:	6063      	str	r3, [r4, #4]
  368faa:	4b06      	ldr	r3, [pc, #24]	(368fc4 <_ZN14IFileStreamGlfD0Ev+0x38>)
  368fac:	1c20      	adds	r0, r4, #0
  368fae:	58eb      	ldr	r3, [r5, r3]
  368fb0:	3308      	adds	r3, #8
  368fb2:	6023      	str	r3, [r4, #0]
  368fb4:	f718 fa36 	bl	281424 <_ZdlPv>
  368fb8:	1c20      	adds	r0, r4, #0
  368fba:	bd70      	pop	{r4, r5, r6, pc}
  368fbc:	0030abf0 	.word	0x0030abf0
  368fc0:	000015f4 	.word	0x000015f4
  368fc4:	0000211c 	.word	0x0000211c
