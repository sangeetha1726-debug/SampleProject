reportextension 50110 FixedAssetRepExt extends "Fixed Asset - Details"
{
    dataset
    {
        // Add changes to dataitems and columns here
        add("Fixed Asset")
        {
            column(FA_Subclass_Code; "FA Subclass Code")
            {
            }
        }
    }
    requestpage
    {
    // Add changes to the requestpage here
    }
//     trigger OnPreReport()
//     begin
// if 
//     end;
//     var
//  DeprBookCode: Code[10];
}
