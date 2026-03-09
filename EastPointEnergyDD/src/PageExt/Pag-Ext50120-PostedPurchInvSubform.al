pageextension 50121 "DD Posted Purch Inv Sub" extends "Posted Purch. Invoice Subform"
{
    layout
    {
        addafter("Job No.")
        {
            field("Job Planning Line No."; Rec."Job Planning Line No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number of the related job planning line.';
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