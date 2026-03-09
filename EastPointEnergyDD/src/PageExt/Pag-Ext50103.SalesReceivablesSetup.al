pageextension 50103 "Sales & Receivables Setup Ext" extends "Sales & Receivables Setup"
{
    layout
    {
        addlast(General)
        {
            field("Discount Account"; Rec."Discount Account")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Discount Account';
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