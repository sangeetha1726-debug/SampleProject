pageextension 50114 PmtReconJrnl1 extends "Pstd. Pmt. Recon. Subform"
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