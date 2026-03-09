tableextension 50103 "Sales Header Ext" extends "Sales Header"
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
            TableRelation = Job."No.";

            trigger OnValidate()
            var
                myInt: Integer;
            begin
                RecreateSalesLines("Project Code");
            end;
        }
        field(50003; "Project Task No"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Project Task No';
            TableRelation = "Job Task"."Job Task No." where("Job No." = field("Project Code"));

            trigger OnValidate()
            var
                myInt: Integer;
            begin
                RecreateSalesLines("Project Task No");
            end;
        }
        //>> DD5323 ++07/11/24 // New fields added 

        //<< DD5323 ++12/17/24 // Created two new fields to HideDialogue Box while Creating Purchase Invoice and Project Jrnl Automatically// 
        field(50004; AutoCreatePI; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "AutoCreateJobJrnl"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        //<< DD5323 ++12/17/24 // Created two new fields to HideDialogue Box while Creating Purchase Invoice and Project Jrnl Automatically//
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