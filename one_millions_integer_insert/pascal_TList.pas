program pascal_test_tlist;
{$mode objfpc}{$H+}

uses
  SysUtils, Generics.Collections;

type
  TIntList = specialize TList<Integer>;

var
  test_list: TIntList;
  i: Integer;
begin
  test_list := TIntList.Create;
  try
  test_list.Capacity := 1000000;
    WriteLn('Adding 1 million integers to the TList...');
    for i := 0 to 999999 do
      test_list.Add(i);
    WriteLn('Finished adding integers to the TList.');

    WriteLn('Removing 1 million integers from the TList...');
    for i := 0 to 999999 do
      test_list.Delete(test_list.Count - 1);
    WriteLn('Finished removing integers from the TList.');
  finally
    test_list.Free;
  end;
end.

