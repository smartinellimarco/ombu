program Test;

procedure Nop;
//        ^^^ !@asm
asm
  mov eax, 1
      ^^^ @nasm
end;

begin
end.
