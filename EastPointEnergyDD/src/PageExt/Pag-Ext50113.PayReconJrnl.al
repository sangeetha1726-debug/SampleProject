pageextension 50113 PmtReconJrnl extends "Payment Reconciliation Journal"
{
    layout
    {
        addafter("Account No.")
        {
            field("Project Code"; Rec."Project Code")
            {
                ApplicationArea = basic, suite;
            }
            field("Project Task No"; Rec."Project Task No")
            {
                ApplicationArea = basic, suite;
            }

        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}