pageextension 50111 VLE extends "Vendor Ledger Entries"
{
    layout
    {
        addafter("Vendor Name")
        {
            field("IDD Expired"; Rec."IDD Expired")
            {
                ApplicationArea = all;
            }
            field("IDD Expiry Date"; Rec."IDD Expiry Date")
            {
                ApplicationArea = all;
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