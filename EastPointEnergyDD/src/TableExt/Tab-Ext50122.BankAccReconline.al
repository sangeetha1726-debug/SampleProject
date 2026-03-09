tableextension 50122 BankAccReconline extends "Bank Acc. Reconciliation Line"
{
    fields
    {
        field(50100; "Project Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Project No';
            TableRelation = Job."No.";
        }
        field(50101; "Project Task No"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Project Task No';
            TableRelation = "Job Task"."Job Task No." where("Job No." = field("Project Code"));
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