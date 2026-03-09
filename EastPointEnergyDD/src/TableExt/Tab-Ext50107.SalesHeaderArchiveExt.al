tableextension 50107 "Sales Header Archive Ext" extends "Sales Header Archive"
{
    fields
    {
        field(50000; "Purchase Cost Per Unit"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Cost Per Unit';
        }
        field(50001; "Posted Purchase Invoice No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Purchase Invoice No.';
        }
        //<< DD5323 ++07/11/24 // New fields added 
        field(50002; "Project Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Project No';
        }
        field(50003; "Project Task No"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Project Task No';
        }
        //>> DD5323 ++07/11/24 // New fields added 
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