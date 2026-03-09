pageextension 50100 VendorCard extends "Vendor Card"
{
    layout
    {
        addafter(Blocked)
        {
            field("IDD Expired"; Rec."IDD Expired")
            {
                Caption = 'IDD Expired';
                ApplicationArea = All;
                ToolTip = 'Defines the IDD State';
            }
            field("IDD Expiry Date"; Rec."IDD Expiry Date")
            {
                Caption = 'IDD Expiry Date';
                ApplicationArea = All;
                ToolTip = 'Defines the IDD Expiry Date';
            }
        }
    }
    actions
    {
        addafter("Purchase Journal")
        {
            action("Send IDD Report")
            {

                ApplicationArea = Basic, Suite;
                Image = SendAsPDF;
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;
                Enabled = false;
                Visible = false;

                trigger OnAction()
                var
                    EmailNotification: Codeunit EmailNotfiVendorIDDExpiryDate;
                begin
                    EmailNotification.Run()
                end;
            }
        }

    }
    var
        myInt: Integer;
}
