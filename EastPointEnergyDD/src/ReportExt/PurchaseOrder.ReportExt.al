reportextension 50101 PurchaseOrder extends "Purchase Order"
{
    dataset
    {
    // Add changes to dataitems and columns here
    }
    requestpage
    {
        layout
        {
            modify(PrintCompanyAddress)
            {
                Enabled = PrintCompanyDetails;
                Editable = true;

                trigger OnAfterValidate()
                var
                    myInt: Integer;
                begin
                    PrintCompanyDetails:=true;
                end;
            }
        }
        trigger OnOpenPage()
        var
        begin
            PrintCompanyDetails:=true;
        end;
    }
    trigger OnPreReport()
    var
        myInt: Integer;
    begin
        PrintCompanyDetails:=true;
    end;
    var PrintCompanyDetails: Boolean;
}
