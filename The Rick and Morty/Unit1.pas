unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  System.Net.URLClient, System.Net.HttpClient, System.Net.HttpClientComponent,
  REST.Types, REST.Client, Data.Bind.Components, Data.Bind.ObjectScope,System.JSON,pngimage;

type
  TForm1 = class(TForm)
    Panel1: TPanel;
    GridPanel1: TGridPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Edit1: TEdit;
    Button1: TButton;
    GridPanel2: TGridPanel;
    Panel4: TPanel;
    pnlname: TPanel;
    Panel5: TPanel;
    pnlstatus: TPanel;
    pnlespecie: TPanel;
    Panel6: TPanel;
    NetHTTPClient1: TNetHTTPClient;
    RESTClient1: TRESTClient;
    RESTResponse1: TRESTResponse;
    RESTRequest1: TRESTRequest;
    Image1: TImage;
    procedure Button1Click(Sender: TObject);
    procedure CarregarImagem(LURLIMG:string);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
var
  LNome,LURLIMG:string;
  lJsonObject:TJSONObject;

begin
Panel4.Visible:=True;
 RESTClient1.BaseURL:='https://rickandmortyapi.com/api/character/'+Trim(Edit1.Text);
 RESTRequest1.Method:=rmGET;
 try
   RESTRequest1.Execute;
   if RESTResponse1.StatusCode=200 then
   begin
     lJsonObject:=RESTResponse1.JSONValue as TJSONObject;
     pnlname.Caption:='NOME:  '+lJsonObject.GetValue<string>('name');
     pnlstatus.Caption:='STATUS:  '+lJsonObject.GetValue<string>('status');
     pnlespecie.Caption:='ESPECIE:  '+lJsonObject.GetValue<string>('species');
     LURLIMG:=lJsonObject.GetValue<string>('image');
       LURLIMG := lJsonObject.GetValue<string>('image');

  CarregarImagem(LURLIMG);
   end;

 except on E: Exception do
   ShowMessage('deu erro');
 end;

end;

procedure TForm1.CarregarImagem(LURLIMG: string);
var
  LMemoryStream: TMemoryStream;
begin
  LMemoryStream := TMemoryStream.Create;
  try
    NetHTTPClient1.Get(LURLIMG, LMemoryStream);

    LMemoryStream.Position := 0;
    Image1.Picture.LoadFromStream(LMemoryStream);
  finally
    LMemoryStream.Free;
  end;
end;

end.
