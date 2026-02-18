unit MainForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ShellAPI;

type
  TfrmMain = class(TForm)
    lblCommand: TLabel;
    edtCommandLine: TEdit;
    btnRunProcess: TButton;
    lblShowMode: TLabel;
    cbShowMode: TComboBox;
    memLog: TMemo;
    procedure FormCreate(Sender: TObject);
    procedure btnRunProcessClick(Sender: TObject);
  private
    function RunProcessShell(const ACommandLine: string;
      const AShowCmd: Integer): Boolean;
  public
  end;

var
  frmMain: TfrmMain;

implementation

{$R *.dfm}

procedure TfrmMain.FormCreate(Sender: TObject);
begin
  cbShowMode.Items.Add('SW_HIDE');
  cbShowMode.Items.Add('SW_SHOWNORMAL');
  cbShowMode.Items.Add('SW_SHOWMINIMIZED');
  cbShowMode.Items.Add('SW_SHOWMAXIMIZED');
  cbShowMode.ItemIndex := 1;

  edtCommandLine.Text := 'notepad.exe';
  memLog.Lines.Clear;
  memLog.Lines.Add('Enter a command line and click "Run Process".');
end;

function TfrmMain.RunProcessShell(const ACommandLine: string;
  const AShowCmd: Integer): Boolean;
var
  ExecResult: HINST;
  Params: string;
begin
  Params := '/C ' + ACommandLine;

  ExecResult := ShellExecute(Handle, 'open', 'cmd.exe', PChar(Params), nil,
    AShowCmd);

  Result := ExecResult > 32;

  if Result then
    memLog.Lines.Add('Started: ' + ACommandLine)
  else
    memLog.Lines.Add(Format('Failed (%d): %s', [ExecResult, ACommandLine]));
end;

procedure TfrmMain.btnRunProcessClick(Sender: TObject);
const
  SHOW_MAP: array[0..3] of Integer =
    (SW_HIDE, SW_SHOWNORMAL, SW_SHOWMINIMIZED, SW_SHOWMAXIMIZED);
var
  ShowCmd: Integer;
  CommandLine: string;
begin
  CommandLine := Trim(edtCommandLine.Text);
  if CommandLine = '' then
  begin
    MessageDlg('Please enter a command line.', mtWarning, [mbOK], 0);
    edtCommandLine.SetFocus;
    Exit;
  end;

  if (cbShowMode.ItemIndex < Low(SHOW_MAP)) or
     (cbShowMode.ItemIndex > High(SHOW_MAP)) then
    ShowCmd := SW_SHOWNORMAL
  else
    ShowCmd := SHOW_MAP[cbShowMode.ItemIndex];

  RunProcessShell(CommandLine, ShowCmd);
end;

end.
