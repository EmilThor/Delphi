program Delphi6ShellRunner;

uses
  Forms,
  MainForm in 'MainForm.pas' {frmMain};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'Delphi 6 Shell Runner';
  Application.CreateForm(TfrmMain, frmMain);
  Application.Run;
end.
