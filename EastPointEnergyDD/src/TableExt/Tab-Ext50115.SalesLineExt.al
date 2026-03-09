tableextension 50115 "Sales Line Ext" extends "Sales Line"
{
    fields
    {
        field(50000; "Purchase Cost Per Unit"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Cost Per Unit';
            AutoFormatType = 2;
        }
        field(50001; "Purchase Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(50002; "Primary Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Line No.';
        }
        //<< DD5323 ++07/11/24 // New fields added 
        field(50003; "Project Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Project No';
            Editable = false;
        }
        field(50004; "Project Task No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Project Task No';
            TableRelation = "Job Task"."Job Task No." where("Job No." = field("Project Code"));

            trigger OnValidate()
            var
                myInt: Integer;
            begin
                "Project Task Line" := 0;
            end;
        }
        //>> DD5323 ++07/11/24 // New fields added 

        //<< DD5323 ++07/22/25 // Created new field to link Project Task Line with Sales Header
        field(50006; "Project Task Line"; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'Project Task Line';
            TableRelation = "Job Planning Line"."Line No." where("Job No." = field("Project Code"), "Job Task No." = field("Project Task No"));
        }
        //>> DD5323 ++07/22/25 // Created new field to link Project Task Line with Sales Header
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