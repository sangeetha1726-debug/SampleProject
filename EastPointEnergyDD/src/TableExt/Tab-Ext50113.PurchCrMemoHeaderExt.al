tableextension 50113 "Purch. Cr. Memo Hdr. Ext" extends "Purch. Cr. Memo Hdr."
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