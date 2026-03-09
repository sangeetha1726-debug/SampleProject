pageextension 50110 "Posted Sales Inv. Subform Ext" extends "Posted Sales Invoice Subform"
{
    layout
    {
        addafter("Unit Price")
        {
            field("Purchase Quantity"; Rec."Purchase Quantity")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of Purchase Quantity';
            }
            field("Purchase Cost Per Unit"; Rec."Purchase Cost Per Unit")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of Purchase Cost Per Unit';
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
            field("Project Task Line"; Rec."Project Task Line")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Project Task Line field.', Comment = '%';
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