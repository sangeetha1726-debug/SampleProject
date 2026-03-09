pageextension 50101 UserSetup extends "User Setup"
{
    layout
    {
        addafter("Allow Posting To")
        {
            field("IDD Expire notification"; Rec."IDD Expire notification")
            {
                ApplicationArea = All;
            }
        }
    }
    var myInt: Integer;
}
