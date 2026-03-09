report 50100 "Vendor IDD Expiry Date"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    //DefaultRenderingLayout = LayoutName;
    DefaultLayout = RDLC;
    RDLCLayout = './VendorIDDExpiryDateNew.rdlc';

    dataset
    {
        dataitem(Vendor; Vendor)
        {
            RequestFilterFields = "No.", "IDD Expiry Date";
            DataItemTableView = where("IDD Expired" = const(true), "IDD Expiry Date" = filter(<> 0D & .. 'WorkDate+30D'));//'WorkDate' .. 'WorkDate+30D'));

            column(No_; "No.")
            {
            }
            column(Name; Name)
            {
            }
            column(IDD_Expired; "IDD Expired")
            {
            }
            column(IDD_Expiry_Date; "IDD Expiry Date")
            {
            }
            trigger OnPreDataItem()
            var
                myInt: Integer;
            begin
                SetRange("IDD Expired", true);
                // SetRange("IDD Expiry Date", WorkDate, WorkDate + 30);
            end;

            // trigger OnAfterGetRecord()
            // var
            //     myInt: Integer;
            // begin
            //     GlbCount += 1;
            // end;

            // trigger OnPostDataItem()
            // var
            //     myInt: Integer;
            // begin
            //     Message('%1', GlbCount);
            // end;
        }
    }
    // rendering
    // {
    //     layout(LayoutName)
    //     {
    //         Type = RDLC;
    //         LayoutFile = 'VendorIDDExpiryDate.rdl';
    //     }
    // }
    var
        GlbCount: Integer;
}
