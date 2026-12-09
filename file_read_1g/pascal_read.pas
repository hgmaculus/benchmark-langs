program FileToStdout;

{$mode objfpc}{$H+}

uses
  SysUtils;

const
  BufSize = 8192;

var
  FileName: string;
  InFile, OutFile: file;
  Buffer: array[0..BufSize - 1] of Byte;
  BytesRead: LongInt;
  BytesWritten: SmallInt;
begin
  if ParamCount > 0 then
    FileName := ParamStr(1)
  else
    FileName := 'input.txt';

  Assign(InFile, FileName);
  {$I-}
  Reset(InFile, 1);
  {$I+}
  if IOResult <> 0 then
  begin
    WriteLn(ErrOutput, 'Error: could not open file ''', FileName, '''');
    Halt(1);
  end;

  Assign(OutFile, '');
  {$I-}
  Rewrite(OutFile, 1);
  {$I+}
  if IOResult <> 0 then
  begin
    Close(InFile);
    WriteLn(ErrOutput, 'Error: could not open stdout');
    Halt(1);
  end;

  try
    while not EOF(InFile) do
    begin
      {$I-}
      BlockRead(InFile, Buffer, BufSize, BytesRead);
      {$I+}
      if IOResult <> 0 then
      begin
        WriteLn(ErrOutput, 'Error: failed while reading ''', FileName, '''');
        Halt(1);
      end;

      if BytesRead > 0 then
      begin
        BytesWritten := 0;
        {$I-}
        BlockWrite(OutFile, Buffer, BytesRead, BytesWritten);
        {$I+}
        if (IOResult <> 0) or (BytesWritten <> BytesRead) then
        begin
          WriteLn(ErrOutput, 'Error: failed while writing to stdout');
          Halt(1);
        end;
      end;
    end;
  finally
    Close(OutFile);
    Close(InFile);
  end;
end.