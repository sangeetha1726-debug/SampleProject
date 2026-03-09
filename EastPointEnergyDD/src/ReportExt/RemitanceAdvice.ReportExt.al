reportextension 50102 RemitanceAdvice extends 400
{
    RDLCLayout = './src/Purchases/Reports/RemittanceAdviceEntries.rdl';
    WordLayout = './src/Purchases/Reports/RemittanceAdvice-EmailBody.docx';

    dataset
    {
        add("Vendor Ledger Entry")
        {
            column(CompanyInfoPicture; CompanyInfo1.Picture)
            {
            }
            column(Payment_Method_Code; "Payment Method Code")
            {
            }
            column(Posting_Date; Format("Posting Date", 0, 0))
            {
            }
            column(Vendor_Name; "Vendor Name")
            {
            }
        }
    }
    requestpage
    {
        // Add changes to the requestpage here
    }
    trigger OnPreReport()
    var
        myInt: Integer;
    begin
        CompanyInfo1.Get();
        CompanyInfo1.CalcFields(Picture);
    end;

    var
        CompanyInfo1: Record "Company Information";
        VendLed: Page "Vendor Ledger Entries";
}
