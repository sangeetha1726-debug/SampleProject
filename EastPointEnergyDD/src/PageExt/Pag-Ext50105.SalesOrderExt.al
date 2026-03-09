pageextension 50105 "Sales Order Ext" extends "Sales Order"
{
    layout
    {
        addlast(General)
        {
            field("Purchase Cost Per Unit"; Rec."Purchase Cost Per Unit")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Purchase Cost Per Unit';
                Visible = false;
            }
            field("Posted Purchase Invoice No."; Rec."Posted Purchase Invoice No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Posted Purchase Invoice No.';

                trigger OnDrillDown()
                var
                    PurchInvHeadL: Record "Purch. Inv. Header";
                    PostedPurchaseInv: Page "Posted Purchase Invoice";
                begin
                    PurchInvHeadL.Reset();
                    PurchInvHeadL.SetRange("No.", Rec."Posted Purchase Invoice No.");
                    if PurchInvHeadL.FindFirst() then begin
                        PostedPurchaseInv.SetTableView(PurchInvHeadL);
                        PostedPurchaseInv.Run();
                    end;
                end;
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