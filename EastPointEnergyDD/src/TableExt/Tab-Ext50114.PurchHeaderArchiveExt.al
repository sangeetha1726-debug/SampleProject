tableextension 50114 "Purchase Header Archive Ext" extends "Purchase Header Archive"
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