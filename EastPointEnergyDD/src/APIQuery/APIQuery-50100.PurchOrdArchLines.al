query 50100 "Purch Order Arch Lines"
{
    Caption = 'Purchase Order Archive Lines';
    QueryType = API;
    APIPublisher = 'DemandDynamics';
    APIGroup = 'APIQuery';
    APIVersion = 'v1.0';
    EntityName = 'PurchOrderArchLines';
    EntitySetName = 'PurchOrderArchLines';

    elements
    {
        dataitem(Purchase_Line_Archive; "Purchase Line Archive")
        {
            column(Document_Type; "Document Type")
            {
                Caption = 'Document Type';
            }
            column(Buy_from_Vendor_No; "Buy-from Vendor No.")
            {
                Caption = 'Buy-from Vendor No.';
            }
            column(Document_No; "Document No.")
            {
                Caption = 'Document No.';
            }
            column(Line_No; "Line No.")
            {
                Caption = 'Line No';
            }
            column(Type; Type)
            {
                Caption = 'Type';
            }
            column(no; "No.")
            {
            }
            column(locationCode; "Location Code")
            {
            }
            column(postingGroup; "Posting Group")
            {
            }
            column(expectedReceiptDate; "Expected Receipt Date")
            {
            }
            column(description; Description)
            {
            }
            column(description2; "Description 2")
            {
            }
            column(unitOfMeasure; "Unit of Measure")
            {
            }
            column(quantity; Quantity)
            {
            }
            column(outstandingQuantity; "Outstanding Quantity")
            {
            }
            column(qtyToInvoice; "Qty. to Invoice")
            {
            }
            column(qtyToReceive; "Qty. to Receive")
            {
            }
            column(directUnitCost; "Direct Unit Cost")
            {
            }
            column(unitCost; "Unit Cost")
            {
            }
            column(amount; Amount)
            {
            }
            column(allowInvoiceDisc; "Allow Invoice Disc.")
            {
            }
            column(lineDiscount; "Line Discount %")
            {
            }
            column(lineDiscountAmount; "Line Discount Amount")
            {
            }
            column(invDiscAmountToInvoice; "Inv. Disc. Amount to Invoice")
            {
            }
            column(outstandingAmount; "Outstanding Amount")
            {
            }
            column(qtyRcdNotInvoiced; "Qty. Rcd. Not Invoiced")
            {
            }
            column(amtRcdNotInvoiced; "Amt. Rcd. Not Invoiced")
            {
            }
            column(quantityReceived; "Quantity Received")
            {
            }
            column(quantityInvoiced; "Quantity Invoiced")
            {
            }
            column(genBusPostingGroup; "Gen. Bus. Posting Group")
            {
            }
            column(genProdPostingGroup; "Gen. Prod. Posting Group")
            {
            }
            column(systemId; SystemId)
            {
            }
            column(systemCreatedAt; SystemCreatedAt)
            {
            }
            column(systemCreatedBy; SystemCreatedBy)
            {
            }
            column(systemModifiedAt; SystemModifiedAt)
            {
            }
            column(systemModifiedBy; SystemModifiedBy)
            {
            }
            column(irs1099Liable; "IRS 1099 Liable")
            {
            }
            column(shortcutDimension1Code; "Shortcut Dimension 1 Code")
            {
            }
            column(shortcutDimension2Code; "Shortcut Dimension 2 Code")
            {
            }

        }
    }

}
