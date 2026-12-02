/* _ZN13FileSystemGlf12openSavefileEPKc
 * FileSystemGlf::openSavefile(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72454
 * Address: 0x00368e21  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemGlf
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72454
 * Status: analysis listing
 */

00368e20 <_ZN13FileSystemGlf12openSavefileEPKc>:
  368e20:	b570      	push	{r4, r5, r6, lr}
  368e22:	4c0b      	ldr	r4, [pc, #44]	(368e50 <_ZN13FileSystemGlf12openSavefileEPKc+0x30>)
  368e24:	1c0e      	adds	r6, r1, #0
  368e26:	490b      	ldr	r1, [pc, #44]	(368e54 <_ZN13FileSystemGlf12openSavefileEPKc+0x34>)
  368e28:	447c      	add	r4, pc
  368e2a:	22de      	movs	r2, #222
  368e2c:	1861      	adds	r1, r4, r1
  368e2e:	2301      	movs	r3, #1
  368e30:	2008      	movs	r0, #8
  368e32:	f718 fb75 	bl	281520 <_Z11CustomAllocjPKcii>
  368e36:	4b08      	ldr	r3, [pc, #32]	(368e58 <_ZN13FileSystemGlf12openSavefileEPKc+0x38>)
  368e38:	1c05      	adds	r5, r0, #0
  368e3a:	1c31      	adds	r1, r6, #0
  368e3c:	58e3      	ldr	r3, [r4, r3]
  368e3e:	3308      	adds	r3, #8
  368e40:	6003      	str	r3, [r0, #0]
  368e42:	2300      	movs	r3, #0
  368e44:	6043      	str	r3, [r0, #4]
  368e46:	f7ff ffd1 	bl	368dec <_ZN14IFileStreamGlf4OpenEPKc>
  368e4a:	1c28      	adds	r0, r5, #0
  368e4c:	bd70      	pop	{r4, r5, r6, pc}
  368e4e:	46c0      	nop			(mov r8, r8)
  368e50:	0030ad5c 	.word	0x0030ad5c
  368e54:	fff513b8 	.word	0xfff513b8
  368e58:	000015f4 	.word	0x000015f4
