pageextension 50115 PurchInvSubform extends "Purch. Invoice Subform"
{
    layout
    {
        modify("Job No.")
        {
            Visible = true;
        }
        modify("Job Task No.")
        {
            Visible = true;
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}