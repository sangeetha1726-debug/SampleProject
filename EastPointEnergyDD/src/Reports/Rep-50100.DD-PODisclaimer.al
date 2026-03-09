report 50101 "DD Purchase Order Disclaimer"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultRenderingLayout = LayoutName;
    UseRequestPage = false;

    dataset
    {
        dataitem(DataItemName; "Purchase Header")
        {
            column(Vendor_Name; "Buy-from Vendor Name")
            {

            }
        }
    }

    rendering
    {
        layout(LayoutName)
        {
            Type = RDLC;
            LayoutFile = 'PO Disclaimer.RDLC';
        }
    }

    trigger OnPreReport()
    var
        myInt: Integer;
    begin

    end;

    procedure PopulateVendorName(var PurchaseHeader: record "Purchase Header")
    var
        LVendorName: Text[100];
    begin
        LVendorName := PurchaseHeader."Buy-from Vendor Name"
    end;

    procedure GetVendorName(var PVendorName: Text[100])
    begin
        GlbVendorName := PVendorName;
    end;

    var
        GlbVendorName: Text[100];
}