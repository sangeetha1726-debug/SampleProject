pageextension 50106 "Sales Invoice Ext" extends "Sales Invoice"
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

    // // DD5323 12/17/24 // Modified the Post button to add validations before posting of Purchase Invoice, Sales Invoice & Project Journal //
    // actions
    // {
    //     modify(Post)
    //     {
    //         trigger OnBeforeAction()
    //         var
    //             LCustomer: Record Customer;
    //             LSalesLine: Record "Sales Line";
    //             SalesReceivableSetupL: Record "Sales & Receivables Setup";
    //             GenPostingSetup: Record "General Posting Setup";
    //             GenPostingSetupError: Label 'No Gen. Posting Setup Exists for "Gen. Bus. Posting Group: %1" and "Gen. Prod. Posting Group: %2';
    //             LPostPurchInv: Boolean;
    //             LPostJobJrnl: Boolean;
    //         begin
    //             LPostPurchInv := false;
    //             LPostJobJrnl := false;
    //             LCustomer.get(Rec."Sell-to Customer No.");
    //             If LCustomer."Vendor No." <> '' then begin
    //                 SalesReceivableSetupL.Get();
    //                 SalesReceivableSetupL.TestField("Discount Account");
    //                 Rec.TestField("Gen. Bus. Posting Group");
    //                 LSalesLine.Reset();
    //                 LSalesLine.SetRange("Document Type", Rec."Document Type");
    //                 LSalesLine.SetRange("Document No.", Rec."No.");
    //                 if LSalesLine.FindSet() then
    //                     repeat
    //                         if LSalesLine.Type = LSalesLine.Type::Item then begin
    //                             LSalesLine.TestField("Purchase Quantity");
    //                             LSalesLine.TestField("Purchase Cost Per Unit");
    //                         end;
    //                         LSalesLine.TestField("Gen. Prod. Posting Group");
    //                         LSalesLine.TestField("Gen. Bus. Posting Group");
    //                         LSalesLine.TestField("No.");
    //                         LSalesLine.Validate(Quantity);
    //                         LSalesLine.Validate("Unit Price");
    //                         GenPostingSetup.Reset();
    //                         GenPostingSetup.SetRange("Gen. Bus. Posting Group", LSalesLine."Gen. Bus. Posting Group");
    //                         GenPostingSetup.SetRange("Gen. Prod. Posting Group", LSalesLine."Gen. Prod. Posting Group");
    //                         if not GenPostingSetup.FindFirst() then
    //                             Error(GenPostingSetupError, LSalesLine."Gen. Bus. Posting Group", LSalesLine."Gen. Prod. Posting Group")
    //                         else if GenPostingSetup.FindFirst() then
    //                             GenPostingSetup.TestField("Sales Account");
    //                     until LSalesLine.Next() = 0;
    //                 LPostPurchInv := true;
    //             end;

    //             If Rec."Project Code" <> '' then begin
    //                 Rec.TestField("Project Task No");
    //                 LSalesLine.Reset();
    //                 LSalesLine.SetRange("Document Type", Rec."Document Type");
    //                 LSalesLine.SetRange("Document No.", Rec."No.");
    //                 LSalesLine.SetRange(Type, LSalesLine.Type::Item);
    //                 if LSalesLine.FindSet() then
    //                     repeat
    //                         LSalesLine.TestField("Project Code");
    //                         LSalesLine.TestField("Project Task No");
    //                     until LSalesLine.Next() = 0;
    //                 LPostJobJrnl := true;
    //             end;
    //         end;
    //     }
    // }
    // // DD5323 12/17/24 // Modified the Post button to add validations before posting of Purchase Invoice, Sales Invoice & Project Journal //

    procedure CreatePostPurchaseInvoice(PSalesHead: Record "Sales Header")
    var
        LPurchHeader: Record "Purchase Header";
        LPurchLine: Record "Purchase Line";
        LCustomer: Record Customer;
        LSalesLine: Record "Sales Line";
        LPurchInvHead: Record "Purch. Inv. Header";
        LPurchNo: Code[20];
    begin
        Clear(LPurchNo);

        LPurchHeader.Reset();
        LPurchHeader.SetRange("Vendor Invoice No.", PSalesHead."No.");
        if not LPurchHeader.FindFirst() then begin
            LPurchHeader.Init();
            LPurchHeader.Validate("Document Type", LPurchHeader."Document Type"::Invoice);
            LPurchHeader."No." := '';
            LPurchHeader.Insert(true);
            LPurchHeader.Validate("Buy-from Vendor No.", LCustomer."Vendor No.");
            LPurchHeader.Validate("Posting Date", PSalesHead."Posting Date");
            LPurchHeader.Validate("Vendor Invoice No.", PSalesHead."No.");
            LPurchHeader.Validate("Auto Generated Invoice", true);
            LPurchHeader.Validate("Tax Area Code", PSalesHead."Tax Area Code");
            LPurchHeader.Modify();
            LPurchNo := LPurchHeader."No.";

            LSalesLine.Reset();
            LSalesLine.SetCurrentKey("Line No.");
            LSalesLine.SetRange("Document Type", PSalesHead."Document Type");
            LSalesLine.SetRange("Document No.", PSalesHead."No.");
            LSalesLine.SetFilter(Type, '<>%1', LSalesLine.Type::"G/L Account");
            LSalesLine.SetAscending("Line No.", true);
            if LSalesLine.FindSet() then
                repeat
                    LPurchLine.Init();
                    LPurchLine.Validate("Document Type", LPurchHeader."Document Type");
                    LPurchLine.Validate("Document No.", LPurchHeader."No.");
                    LPurchLine.Validate("Line No.", FindLastUsedLineNo(LPurchLine."Document Type", LPurchLine."Document No.") + 10000);
                    LPurchLine.Validate(Type, LSalesLine.Type);
                    LPurchLine.Validate("No.", LSalesLine."No.");
                    LPurchLine.Validate(Quantity, LSalesLine."Purchase Quantity");
                    LPurchLine.Validate("Unit of Measure Code", LSalesLine."Unit of Measure Code");
                    LPurchLine.Validate("Tax Area Code", LSalesLine."Tax Area Code");
                    LPurchLine.Validate("Tax Group Code", LSalesLine."Tax Group Code");
                    LPurchLine.Validate("Dimension Set ID", LSalesLine."Dimension Set ID");
                    LPurchLine.Validate("Unit Cost", LSalesLine."Purchase Cost Per Unit");
                    LPurchLine.Validate("Direct Unit Cost", LSalesLine."Purchase Cost Per Unit");
                    LPurchLine.Insert();

                    InsertSalesLine(PSalesHead, LSalesLine);
                until LSalesLine.Next() = 0;
            //end
            //else
            //PurchNo := PurchHeaderL."No.";

            CODEUNIT.Run(CODEUNIT::"Purch.-Post", LPurchHeader);
            LPurchInvHead.Reset();
            LPurchInvHead.SetRange("Pre-Assigned No.", LPurchNo);
            LPurchInvHead.FindFirst();
            PSalesHead."Posted Purchase Invoice No." := LPurchInvHead."No.";
            PSalesHead.Modify();
        end;
    end;

    procedure FindLastUsedLineNo(PPurchDocType: Enum "Purchase Document Type"; PPurchNo: Code[20]): Integer
    var
        LPurchLine: Record "Purchase Line";
    begin
        LPurchLine.Reset();
        LPurchLine.SetCurrentKey("Line No.");
        LPurchLine.SetRange("Document Type", PPurchDocType);
        LPurchLine.SetRange("Document No.", PPurchNo);
        LPurchLine.SetAscending("Line No.", true);
        if LPurchLine.FindLast() then
            exit(LPurchLine."Line No.")
        else
            exit(0);
    end;

    procedure InsertSalesLine(PSalesHead: Record "Sales Header"; PSalesLine: Record "Sales Line")
    var
        LSalesLine: Record "Sales Line";
        LSalesReceivableSetup: Record "Sales & Receivables Setup";
        LSalesLine1: Record "Sales Line";
    begin

        LSalesLine.Init();
        LSalesLine.Validate("Document Type", PSalesHead."Document Type");
        LSalesLine.Validate("Document No.", PSalesHead."No.");
        LSalesLine.Validate("Line No.", FindLastUsedSalesLineNo(PSalesHead));
        LSalesLine.Validate(Type, LSalesLine.Type::"G/L Account");
        LSalesLine.Validate("No.", LSalesReceivableSetup."Discount Account");
        LSalesLine.Validate(Quantity, -1 * PSalesLine.Quantity);
        LSalesLine.Validate("Unit Price", PSalesLine."Purchase Cost Per Unit");
        LSalesLine1.Reset();
        LSalesLine1.SetCurrentKey("Line No.");
        LSalesLine1.SetRange("Document Type", PSalesHead."Document Type");
        LSalesLine1.SetRange("Document No.", PSalesHead."No.");
        LSalesLine1.SetAscending("Line No.", true);
        if LSalesLine1.FindFirst() then begin
            LSalesLine.Validate("Unit of Measure Code", LSalesLine1."Unit of Measure Code");
            LSalesLine.Validate("Tax Area Code", LSalesLine1."Tax Area Code");
            LSalesLine.Validate("Tax Group Code", LSalesLine1."Tax Group Code");
            LSalesLine.Validate("Dimension Set ID", LSalesLine1."Dimension Set ID");
        end;
        LSalesLine."Primary Line No." := PSalesLine."Line No.";
        LSalesLine.Insert();
    end;

    procedure FindLastUsedSalesLineNo(PSalesHead: Record "Sales Header"): Integer
    var
        LSalesLine: Record "Sales Line";
    begin
        LSalesLine.Reset();
        LSalesLine.SetCurrentKey("Line No.");
        LSalesLine.SetRange("Document Type", PSalesHead."Document Type");
        LSalesLine.SetRange("Document No.", PSalesHead."No.");
        LSalesLine.SetAscending("Line No.", true);
        if LSalesLine.FindLast() then
            exit(LSalesLine."Line No." + 10000);
    end;

    var
        myInt: Integer;
}