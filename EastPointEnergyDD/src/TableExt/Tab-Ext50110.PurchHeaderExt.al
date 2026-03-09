tableextension 50110 "Purchase Header Ext" extends "Purchase Header"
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