program c_test_malloc_pas;

{$mode objfpc}{$H+}

uses
  SysUtils;

type
  PInt32 = ^Int32;

const
  CAPACITY = 1000000;

var
  test_array: PInt32;
  ptr: PInt32;
  size: LongInt;
  i: LongInt;
begin
  size := 0;
  test_array := nil;

  GetMem(test_array, CAPACITY * SizeOf(Int32));
  if test_array = nil then
  begin
    WriteLn(ErrOutput, 'Error allocating memory');
    Halt(1);
  end;

  WriteLn('Adding 1 million integers to the array...');
  for i := 0 to CAPACITY - 1 do
  begin
    ptr := test_array + size;
    ptr^ := i;
    Inc(size);
  end;
  WriteLn('Finished adding integers to the array.');

  { WriteLn('Current value : ', (test_array + 1000)^); }

  WriteLn('Removing 1 million integers from the array...');
  for i := 0 to CAPACITY - 1 do
  begin
    if size > 0 then
      Dec(size);
  end;
  WriteLn('Finished removing integers from the array.');

  FreeMem(test_array);
end.
