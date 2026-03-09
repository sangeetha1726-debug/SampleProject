tableextension 50101 Usersetup extends "User Setup"
{
    fields
    {
        field(50000; "IDD Expire notification"; Boolean)
        {
            Caption = 'IDD Expire notification';
            DataClassification = CustomerContent;
        }
    }
    var
        myInt: Integer;
}
