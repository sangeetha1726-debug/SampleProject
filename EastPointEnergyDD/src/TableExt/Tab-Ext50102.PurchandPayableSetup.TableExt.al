tableextension 50102 PurchandPayableSetup extends "Purchases & Payables Setup"
{
    fields
    {
        field(50000; "IDD Expire notification"; Text[80])
        {
            Caption = 'IDD Expire notification';
            DataClassification = CustomerContent;
        }
    }
    var
        myInt: Integer;
}
