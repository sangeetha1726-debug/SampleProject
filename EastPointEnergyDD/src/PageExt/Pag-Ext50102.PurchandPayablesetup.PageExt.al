pageextension 50102 PurchandPayablesetup extends "Purchases & Payables Setup"
{
    layout
    {
        addafter("Default Accounts")
        {
            group(IDD)
            {
                field("IDD Expire notification"; Rec."IDD Expire notification")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    var myInt: Integer;
}
