/* _ZN10CheckpointD0Ev
 * Checkpoint::~Checkpoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64272
 * Address: 0x0031ddf9  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: Checkpoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64272
 * Status: analysis listing
 */

0031ddf8 <_ZN10CheckpointD0Ev>:
  31ddf8:	b510      	push	{r4, lr}
  31ddfa:	1c04      	adds	r4, r0, #0
  31ddfc:	f7ff ffec 	bl	31ddd8 <_ZN10CheckpointD1Ev>
  31de00:	1c20      	adds	r0, r4, #0
  31de02:	f763 fb0f 	bl	281424 <_ZdlPv>
  31de06:	1c20      	adds	r0, r4, #0
  31de08:	bd10      	pop	{r4, pc}
