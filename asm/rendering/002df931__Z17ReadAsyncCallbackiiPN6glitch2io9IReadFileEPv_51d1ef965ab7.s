/* _Z17ReadAsyncCallbackiiPN6glitch2io9IReadFileEPv
 * ReadAsyncCallback(int, int, glitch::io::IReadFile*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64872
 * Address: 0x002df931  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ReadAsyncCallback
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64872
 * Status: analysis listing
 */

002df930 <_Z17ReadAsyncCallbackiiPN6glitch2io9IReadFileEPv>:
  2df930:	4b03      	ldr	r3, [pc, #12]	(2df940 <_Z17ReadAsyncCallbackiiPN6glitch2io9IReadFileEPv+0x10>)
  2df932:	4a04      	ldr	r2, [pc, #16]	(2df944 <_Z17ReadAsyncCallbackiiPN6glitch2io9IReadFileEPv+0x14>)
  2df934:	447b      	add	r3, pc
  2df936:	589b      	ldr	r3, [r3, r2]
  2df938:	2200      	movs	r2, #0
  2df93a:	701a      	strb	r2, [r3, #0]
  2df93c:	4770      	bx	lr
  2df93e:	46c0      	nop			(mov r8, r8)
  2df940:	00394250 	.word	0x00394250
  2df944:	0000266c 	.word	0x0000266c
