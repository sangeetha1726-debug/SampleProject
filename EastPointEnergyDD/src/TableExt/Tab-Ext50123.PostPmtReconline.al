tableextension 50123 PostPayReconLine extends "Posted Payment Recon. Line"
{
    fields
    {
        field(50100; "Project Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Project No';
        }
        field(50101; "Project Task No"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Project Task No';
        }
        field(50102; "Shortcut Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
        }
        field(50103; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
        }
        field(50104; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
            Editable = false;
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