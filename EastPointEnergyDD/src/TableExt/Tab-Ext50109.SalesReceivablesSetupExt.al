tableextension 50109 "Sales & Receivables Setup Ext" extends "Sales & Receivables Setup"
{
    fields
    {
        field(50000; "Discount Account"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Account';
            TableRelation = "G/L Account";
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