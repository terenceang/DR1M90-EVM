/************************************************************\
**	Copyright (c) 2012-2025 Anlogic Inc.
**	All Right Reserved.
\************************************************************/
/************************************************************\
**	Build time: Sep 01 2025 18:55:36
**	TD version	:	6.2.172242
************************************************************/
module design_0_Concat_0
(
  input   [0:0]                 In0,
  input   [0:0]                 In1,
  input   [0:0]                 In2,
  input   [12:0]                In3,
  output  [15:0]                Dout
);

  Concat_6a1244b0da87
  #(
      .PORT_NUM(4),
      .IN_WIDTH_0(1),
      .IN_WIDTH_1(1),
      .IN_WIDTH_2(1),
      .IN_WIDTH_3(13),
      .OUT_WIDTH(16)
  )Concat_6a1244b0da87_Inst
  (
      .In0(In0),
      .In1(In1),
      .In2(In2),
      .In3(In3),
      .Dout(Dout)
  );
endmodule
