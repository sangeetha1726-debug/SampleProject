reportextension 50103 "DD Std Purch Ord Ext" extends "Standard Purchase - Order"
{
    dataset
    {
        add("Purchase Header")
        {
            column(Vendor_Name; "Purchase Header"."Buy-from Vendor Name")
            {

            }
        }
    }

    rendering
    {
        layout(PurchaseorderSplInsrt)
        {
            Type = Word;
            Caption = 'Purchase - Order Spl Instruction';
            LayoutFile = 'Purchase - Order Spl Instruction.docx';
        }
    }

    // trigger OnPostReport()
    // var
    //     myInt: Integer;
    // begin
    //     Report.RunModal(50101, false, false, "Purchase Header");
    // end;

}