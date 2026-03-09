pageextension 50116 PayJrnl extends "Payment Journal"
{
    layout
    {
        addafter("Transaction Type Code")
        {
            field("Job No."; Rec."Job No.")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Job Task No."; Rec."Job Task No.")
            {
                ApplicationArea = Basic, Suite;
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