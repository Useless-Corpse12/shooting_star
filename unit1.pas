unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, StdCtrls;

type

  { TForm1 }

  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Button5: TButton;
    Edit1: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    PaintBox1: TPaintBox;
    Panel1: TPanel;
    ScrollBar1: TScrollBar;
    ScrollBar2: TScrollBar;
    procedure A1(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure PaintBox1Click(Sender: TObject);
    procedure ScrollBar1Change(Sender: TObject);
    procedure ScrollBar2Change(Sender: TObject);
  private

  public

  end;

var
  Form1: TForm1;
  r,MV,xx,yy:real;

implementation

{$R *.lfm}

function chislo(var s:string):boolean;
const Digit=['0'..'9'];
var
i:integer;
begin
chislo:=true;
for I :=1 to Length(s) do
 if not(s[i] in Digit) then
  begin
    chislo:=false;
    break;
  end;
end;

procedure TForm1.A1(Sender: TObject);
var
  P: Array[0..4] of TPoint;
  P1: Array[0..4] of TPoint;
  i: Integer;
  phi: Double;
begin
  PaintBox1.Canvas.Brush.Color := clnone;
  PaintBox1.Canvas.clear;
  for i := 0 to 4 do
  begin
    phi := 2.0 * pi / 5 * i + pi * r;;
    P[i].X := round(100 * cos(phi) + xx);
    P[i].Y := round(100 * sin(phi) + yy);
  end;
  P1[0] := P[0];
  P1[1] := P[3];
  P1[2] := P[1];
  P1[3] := P[4];
  P1[4] := P[2];
  PaintBox1.Canvas.Brush.Color := clRed;
  PaintBox1.Canvas.Polygon(P1);
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  xx:=xx-10*MV;
  A1(Sender);
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  xx:=xx+10*MV;
  A1(Sender);
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
  yy:=yy+10*MV;
  A1(Sender);
end;


procedure TForm1.Button5Click(Sender: TObject);
begin
  yy:=yy-10*MV;
  A1(Sender);
end;

procedure TForm1.Edit1Change(Sender: TObject);
var f:string;
begin
f:=Edit1.text;
if chislo(f)=true then
 scrollBar2.position:=round((strtofloat(Edit1.text)));
 Edit1.text:=floattostr(scrollBar2.position);
 label5.caption:='or '+ floattostr(scrollBar2.position / 100);
end;



procedure TForm1.FormCreate(Sender: TObject);
begin
  xx:=110;
  yy:=110;
  r:=1.5;
end;

procedure TForm1.PaintBox1Click(Sender: TObject);
begin

end;

procedure TForm1.ScrollBar1Change(Sender: TObject);
begin
  R:=scrollBar1.position/100;
  A1(Sender);
end;

procedure TForm1.ScrollBar2Change(Sender: TObject);
begin
  MV:=scrollBar2.position/100;
  Edit1.text:=floattostr(scrollBar2.position);
  label5.caption:='or '+ floattostr(scrollBar2.position / 100);
end;

end.

