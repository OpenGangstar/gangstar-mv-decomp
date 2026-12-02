/* _ZN14IFileStreamGlf4OpenEPKc
 * IFileStreamGlf::Open(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58821
 * Address: 0x00368ded  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:IFileStreamGlf
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58821
 * Status: analysis listing
 */

00368dec <_ZN14IFileStreamGlf4OpenEPKc>:
  368dec:	b570      	push	{r4, r5, r6, lr}
  368dee:	4b0a      	ldr	r3, [pc, #40]	(368e18 <_ZN14IFileStreamGlf4OpenEPKc+0x2c>)
  368df0:	1c0e      	adds	r6, r1, #0
  368df2:	490a      	ldr	r1, [pc, #40]	(368e1c <_ZN14IFileStreamGlf4OpenEPKc+0x30>)
  368df4:	447b      	add	r3, pc
  368df6:	1c05      	adds	r5, r0, #0
  368df8:	2245      	movs	r2, #69
  368dfa:	1859      	adds	r1, r3, r1
  368dfc:	202c      	movs	r0, #44
  368dfe:	2301      	movs	r3, #1
  368e00:	f718 fb8e 	bl	281520 <_Z11CustomAllocjPKcii>
  368e04:	1c31      	adds	r1, r6, #0
  368e06:	1c04      	adds	r4, r0, #0
  368e08:	f097 ff82 	bl	400d10 <_ZN6glitch2io12CGlfReadFileC1EPKc>
  368e0c:	606c      	str	r4, [r5, #4]
  368e0e:	6823      	ldr	r3, [r4, #0]
  368e10:	1c20      	adds	r0, r4, #0
  368e12:	6bdb      	ldr	r3, [r3, #60]
  368e14:	4798      	blx	r3
  368e16:	bd70      	pop	{r4, r5, r6, pc}
  368e18:	0030ad90 	.word	0x0030ad90
  368e1c:	fff513b8 	.word	0xfff513b8
