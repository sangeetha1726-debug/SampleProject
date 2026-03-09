tableextension 50111 "Purch. Inv. Header Ext" extends "Purch. Inv. Header"
{
    fields
    {
        field(50000; "Auto Generated Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Auto Generated Invoice';
        }
    }

    keys
    {
        // Add changes to keys here
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
}