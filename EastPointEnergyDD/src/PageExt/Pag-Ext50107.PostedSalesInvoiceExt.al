pageextension 50107 "Posted Sales Invoice Ext" extends "Posted Sales Invoice"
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
                Editable = false;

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
            field("Project Code"; Rec."Project Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Project Code.';
            }
            field("Project Task No"; Rec."Project Task No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Project Task No.';
            }
        }
    }

    actions
    {

    }

    var
        myInt: Integer;
}