tableextension 50100 VendorExtension extends Vendor
{
    fields
    {
        field(50000; "IDD Expired"; Boolean)
        {
            Caption = 'IDD Expired';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                Exp: Text;
                ReferDate: Date;
            begin
                if "IDD Expired" = false then begin
                    Blocked := Blocked::All;
                    Clear("IDD Expiry Date");
                end
                else begin
                    Blocked := Blocked::" ";
                    Exp := 'WorkDate + 2Y';
                    ReferDate := WorkDate;
                    "IDD Expiry Date" := CalcDate('CD+2Y');
                end
            end;
        }
        field(50001; "IDD Expiry Date"; Date)
        {
            Caption = 'IDD Expiry Date';
            DataClassification = CustomerContent;
            // DD5323 101524 // Added trigger to check condition//
            trigger OnValidate()
            var
                myInt: Integer;
            begin
                If "IDD Expiry Date" >= Today then begin
                    "IDD Expired" := true;
                    Blocked := Blocked::" ";
                end else begin
                    "IDD Expired" := false;
                    Blocked := Blocked::All;
                end;
                Modify();
            end;
        }
    }
    var
        myInt: Integer;
}
