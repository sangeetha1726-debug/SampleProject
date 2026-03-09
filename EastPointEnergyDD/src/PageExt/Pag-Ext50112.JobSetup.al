pageextension 50112 JobSetup extends "Jobs Setup"
{
    layout
    {
        addlast(General)
        {
            field(GLAccount; Rec.GLAccount)
            {
                Caption = 'G/L Account';
                ApplicationArea = All;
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