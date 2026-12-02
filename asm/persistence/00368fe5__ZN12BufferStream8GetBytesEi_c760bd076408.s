/* _ZN12BufferStream8GetBytesEi
 * BufferStream::GetBytes(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55075
 * Address: 0x00368fe5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55075
 * Status: analysis listing
 */

00368fe4 <_ZN12BufferStream8GetBytesEi>:
  368fe4:	b570      	push	{r4, r5, r6, lr}
  368fe6:	6803      	ldr	r3, [r0, #0]
  368fe8:	2201      	movs	r2, #1
  368fea:	1c04      	adds	r4, r0, #0
  368fec:	695b      	ldr	r3, [r3, #20]
  368fee:	1c0d      	adds	r5, r1, #0
  368ff0:	4798      	blx	r3
  368ff2:	2383      	movs	r3, #131
  368ff4:	00db      	lsls	r3, r3, #3
  368ff6:	58e0      	ldr	r0, [r4, r3]
  368ff8:	4b02      	ldr	r3, [pc, #8]	(369004 <_ZN12BufferStream8GetBytesEi+0x20>)
  368ffa:	1b45      	subs	r5, r0, r5
  368ffc:	58e0      	ldr	r0, [r4, r3]
  368ffe:	1940      	adds	r0, r0, r5
  369000:	bd70      	pop	{r4, r5, r6, pc}
  369002:	46c0      	nop			(mov r8, r8)
  369004:	0000040c 	.word	0x0000040c
