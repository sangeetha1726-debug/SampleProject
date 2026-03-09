codeunit 50101 "Events"
{
    trigger OnRun()
    begin

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post (Yes/No)", 'OnBeforeOnRun', '', false, false)]
    local procedure OnBeforeOnRun(var SalesHeader: Record "Sales Header")
    var
        LCustomer: Record Customer;
        LSalesLine: Record "Sales Line";
        SalesReceivableSetupL: Record "Sales & Receivables Setup";
        GenPostingSetup: Record "General Posting Setup";
        LSalesHdr: Record "Sales Header";
        GenPostingSetupError: Label 'No Gen. Posting Setup Exists for "Gen. Bus. Posting Group: %1" and "Gen. Prod. Posting Group: %2';
        LPostPurchInv: Boolean;
        LPostJobJrnl: Boolean;
    begin
        If SalesHeader."Document Type" = SalesHeader."Document Type"::Invoice then begin
            LPostPurchInv := false;
            LPostJobJrnl := false;
            LCustomer.get(SalesHeader."Sell-to Customer No.");
            If LCustomer."Vendor No." <> '' then begin
                SalesReceivableSetupL.Get();
                SalesReceivableSetupL.TestField("Discount Account");
                SalesHeader.TestField("Gen. Bus. Posting Group");
                LSalesLine.Reset();
                LSalesLine.SetRange("Document Type", SalesHeader."Document Type");
                LSalesLine.SetRange("Document No.", SalesHeader."No.");
                if LSalesLine.FindSet() then
                    repeat
                        if LSalesLine.Type = LSalesLine.Type::Item then begin
                            LSalesLine.TestField("Purchase Quantity");
                            LSalesLine.TestField("Purchase Cost Per Unit");
                        end;
                        LSalesLine.TestField("Gen. Prod. Posting Group");
                        LSalesLine.TestField("Gen. Bus. Posting Group");
                        LSalesLine.TestField("No.");
                        LSalesLine.Validate(Quantity);
                        LSalesLine.Validate("Unit Price");
                        GenPostingSetup.Reset();
                        GenPostingSetup.SetRange("Gen. Bus. Posting Group", LSalesLine."Gen. Bus. Posting Group");
                        GenPostingSetup.SetRange("Gen. Prod. Posting Group", LSalesLine."Gen. Prod. Posting Group");
                        if not GenPostingSetup.FindFirst() then
                            Error(GenPostingSetupError, LSalesLine."Gen. Bus. Posting Group", LSalesLine."Gen. Prod. Posting Group")
                        else if GenPostingSetup.FindFirst() then
                            GenPostingSetup.TestField("Sales Account");
                    until LSalesLine.Next() = 0;
                LPostPurchInv := true;
            end;

            // DD5323 ++ 12/17/24 // Added code to validate for creation of project journal and show dialgue box as per posting //

            If SalesHeader."Project Code" <> '' then begin
                SalesHeader.TestField("Project Task No");
                LSalesLine.Reset();
                LSalesLine.SetRange("Document Type", SalesHeader."Document Type");
                LSalesLine.SetRange("Document No.", SalesHeader."No.");
                LSalesLine.SetRange(Type, LSalesLine.Type::Item);
                if LSalesLine.FindSet() then
                    repeat
                        LSalesLine.TestField("Project Code");
                        LSalesLine.TestField("Project Task No");
                    until LSalesLine.Next() = 0;
                LPostJobJrnl := true;
            end;

            if LPostJobJrnl and LPostPurchInv then begin
                if Confirm('Purchase Invoice and Project Journal will be created and posted along with posting Sales Invoice: %1\ Do you want to proceed?', true, SalesHeader."No.") then begin
                    if SalesHeader."Posted Purchase Invoice No." = '' then
                        CreatePostPurchaseInvoice(SalesHeader);
                end;
            end else if LPostJobJrnl and not LPostPurchInv then begin
                if Confirm('Project Journal will be created and posted along with posting Sales Invoice: %1\ Do you want to proceed?', true, SalesHeader."No.") then begin
                    InsertSalesHeaderToHideDialogue(SalesHeader, LPostJobJrnl);
                end;
            end else if not LPostJobJrnl and LPostPurchInv then begin
                if Confirm('Purchase Invoice will be created and posted along with posting Sales Invoice: %1\ Do you want to proceed?', true, SalesHeader."No.") then begin
                    if SalesHeader."Posted Purchase Invoice No." = '' then begin
                        CreatePostPurchaseInvoice(SalesHeader);
                    end;
                end;
            end;
            // DD5323 ++ 12/17/24 // Added code to validate for creation of project journal and show dialgue box as per posting //
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post (Yes/No)", 'OnBeforeConfirmSalesPost', '', false, false)]
    local procedure OnBeforeConfirmSalesPost(var SalesHeader: Record "Sales Header"; var HideDialog: Boolean; var IsHandled: Boolean; var DefaultOption: Integer; var PostAndSend: Boolean)
    begin
        if (SalesHeader."Posted Purchase Invoice No." <> '') and (SalesHeader."Purchase Cost Per Unit" > 0) then
            HideDialog := true;

        if (SalesHeader."Posted Purchase Invoice No." = '') and (SalesHeader."Purchase Cost Per Unit" > 0) then
            IsHandled := true;

        //<<DD5323 ++11/12/24 // For removing the standard dialog box while posting sales invoice along with purchase invoice //
        if (SalesHeader.AutoCreatePI) or (SalesHeader.AutoCreateJobJrnl) then
            HideDialog := true
        else If not ((SalesHeader.AutoCreatePI) and (SalesHeader.AutoCreateJobJrnl)) then
            IsHandled := true;
        //>>DD5323 ++11/12/24 // For removing the standard dialog box while posting sales invoice along with purchase invoice //
    end;

    //DemandDynamics5316 ++ 08/27/2024
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", 'OnBeforeCheckPurchaseHeaderPendingApproval', '', false, false)]
    local procedure OnBeforeCheckPurchaseHeaderPendingApproval(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    begin
        if PurchaseHeader."Auto Generated Invoice" then
            IsHandled := true;
    end;
    //DemandDynamics5316 -- 08/27/2024


    //<<DD5323 ++11/18/24 // For flowing Project code automatically from Sales Header to Sales line once the data is inserted in Sales Header //
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterInitHeaderDefaults', '', false, false)]

    local procedure OnAfterInitHeaderDefaults(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header"; xSalesLine: Record "Sales Line")
    begin
        SalesLine."Project Code" := SalesHeader."Project Code";
        SalesLine."Project Task No" := SalesHeader."Project Task No";
    end;
    //>>DD5323 ++11/18/24 // For flowing Project code automatically from Sales Header to Sales line once the data is inserted in Sales Header //

    //<<DD5323 ++07/11/24 // For creating project journal while posting sales invoice //
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterPostSalesDoc', '', false, false)]

    local procedure OnAfterPostSalesDoc(var SalesHeader: Record "Sales Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; SalesShptHdrNo: Code[20]; RetRcpHdrNo: Code[20]; SalesInvHdrNo: Code[20]; SalesCrMemoHdrNo: Code[20]; CommitIsSuppressed: Boolean; InvtPickPutaway: Boolean; var CustLedgerEntry: Record "Cust. Ledger Entry"; WhseShip: Boolean; WhseReceiv: Boolean; PreviewMode: Boolean)
    var
        LJobJrnlLine: Record "Job Journal Line";
        LJobJrnlLine1: Record "Job Journal Line";
        LSalesLine: Record "Sales Line";
        LJobSetup: Record "Jobs Setup";
        LlineNo: Integer;
        LSalesInvLine: Record "Sales Invoice Line";
        LGLacc: Code[20];
        LPost: Boolean;
    begin
        LlineNo := 0;
        LJobSetup.Get();
        LPost := false;
        LSalesInvLine.SetRange("Document No.", SalesInvHdrNo);
        LSalesInvLine.SetRange(Type, LSalesInvLine.Type::Item);
        LSalesInvLine.SetFilter("Project Code", '<>%1', '');
        If LSalesInvLine.FindSet() then
            repeat
                // LSalesInvLine.CalcFields("Project Code", "Project Task No");
                LJobJrnlLine.Init();
                LJobJrnlLine."Journal Template Name" := 'JOB';
                LJobJrnlLine."Journal Batch Name" := 'DEFAULT';
                LJobJrnlLine1.SetFilter("Journal Template Name", 'JOB');
                LJobJrnlLine1.SetFilter("Journal Batch Name", 'DEFAULT');
                If LJobJrnlLine1.FindLast() then
                    LlineNo := LJobJrnlLine1."Line No." + 1000
                else
                    LlineNo := 1000;
                LJobJrnlLine."Line No." := LlineNo;
                LJobJrnlLine."Entry Type" := LJobJrnlLine."Entry Type"::Usage;
                LJobJrnlLine."Line Type" := LJobJrnlLine."Line Type"::"Both Budget and Billable";
                LJobJrnlLine.Validate("Posting Date", LSalesInvLine."Posting Date");
                LJobJrnlLine."Document No." := LSalesInvLine."Document No.";
                LJobJrnlLine.Validate("Job No.", LSalesInvLine."Project Code");
                LJobJrnlLine.Validate("Job Task No.", LSalesInvLine."Project Task No");
                LJobJrnlLine.Type := LJobJrnlLine.Type::"G/L Account";
                LJobJrnlLine.Validate("No.", LJobSetup.GLAccount);
                LJobJrnlLine.Validate(Quantity, LSalesInvLine.Quantity);
                LJobJrnlLine.Validate("Unit Cost", LSalesInvLine."Purchase Cost Per Unit");
                LJobJrnlLine.Validate("Unit Price", LSalesInvLine."Unit Price");
                LJobJrnlLine.Validate("Shortcut Dimension 1 Code", LSalesInvLine."Shortcut Dimension 1 Code");
                LJobJrnlLine.Validate("Shortcut Dimension 2 Code", LSalesInvLine."Shortcut Dimension 2 Code");
                LJobJrnlLine.Validate("Dimension Set ID", LSalesInvLine."Dimension Set ID");
                LJobJrnlLine."Auto Post" := true;
                LJobJrnlLine.insert;
                LPost := true;
            until LSalesInvLine.Next() = 0;
        If LPost then begin
            LJobJrnlLine.Reset();
            LJobJrnlLine.SetFilter("Journal Template Name", 'JOB');
            LJobJrnlLine.SetFilter("Journal Batch Name", 'DEFAULT');
            LJobJrnlLine.SetFilter("Document No.", SalesInvHdrNo);
            CODEUNIT.Run(CODEUNIT::"Job Jnl.-Post", LJobJrnlLine);
        end;

    end;
    //>>DD5323 ++07/11/24 // For creating project journal while posting sales invoice //


    //<<DD5323 ++11/12/24 // For capturing Shortcut dimensions from Posted Payment Recon Line table while posting Payment Journal Reconciliation //
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Bank Acc. Reconciliation Post", 'OnTransferToPostPmtApplnOnBeforePostedPmtReconLineInsert', '', false, false)]
    local procedure OnTransferToPostPmtApplnOnBeforePostedPmtReconLineInsert(var PostedPmtReconLine: Record "Posted Payment Recon. Line"; BankAccReconLine: Record "Bank Acc. Reconciliation Line")
    begin
        PostedPmtReconLine."Shortcut Dimension 1 Code" := BankAccReconLine."Shortcut Dimension 1 Code";
        PostedPmtReconLine."Shortcut Dimension 2 Code" := BankAccReconLine."Shortcut Dimension 2 Code";
        PostedPmtReconLine."Dimension Set ID" := BankAccReconLine."Dimension Set ID";
    end;
    //>>DD5323 ++11/12/24 // For capturing Shortcut dimensions from Posted Payment Recon Line table while posting Payment Journal Reconciliation //

    //<<DD5323 ++11/12/24 // For creating project journal while posting Payment Journal Reconciliation //
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Bank Acc. Reconciliation Post", 'OnBeforePostedPmtReconInsert', '', false, false)]
    local procedure OnBeforePostedPmtReconInsert(var PostedPaymentReconHdr: Record "Posted Payment Recon. Hdr"; BankAccReconciliation: Record "Bank Acc. Reconciliation")
    var
        LPostedPaymentReconLine: Record "Posted Payment Recon. Line";
        LJobJrnlLine: Record "Job Journal Line";
        LJobJrnlLine1: Record "Job Journal Line";
        LlineNo: Integer;
        LPost: Boolean;
    begin
        LPost := false;
        LPostedPaymentReconLine.SetRange("Bank Account No.", BankAccReconciliation."Bank Account No.");
        LPostedPaymentReconLine.SetRange("Statement No.", BankAccReconciliation."Statement No.");
        LPostedPaymentReconLine.SetFilter("Project Code", '<>%1', '');
        If LPostedPaymentReconLine.FindSet() then
            repeat
                LJobJrnlLine.Init();
                LJobJrnlLine."Journal Template Name" := 'JOB';
                LJobJrnlLine."Journal Batch Name" := 'DEFAULT';
                LJobJrnlLine1.SetFilter("Journal Template Name", 'JOB');
                LJobJrnlLine1.SetFilter("Journal Batch Name", 'DEFAULT');
                If LJobJrnlLine1.FindLast() then
                    LlineNo := LJobJrnlLine1."Line No." + 1000
                else
                    LlineNo := 1000;
                LJobJrnlLine."Line No." := LlineNo;
                LJobJrnlLine."Entry Type" := LJobJrnlLine."Entry Type"::Usage;
                LJobJrnlLine."Line Type" := LJobJrnlLine."Line Type"::"Both Budget and Billable";
                LJobJrnlLine.Validate("Posting Date", LPostedPaymentReconLine."Transaction Date");
                LJobJrnlLine."Document No." := LPostedPaymentReconLine."Statement No.";
                LJobJrnlLine.Validate("Job No.", LPostedPaymentReconLine."Project Code");
                LJobJrnlLine.Validate("Job Task No.", LPostedPaymentReconLine."Project Task No");
                LJobJrnlLine.Type := LJobJrnlLine.Type::"G/L Account";
                LJobJrnlLine.Validate("No.", LPostedPaymentReconLine."Account No.");
                LJobJrnlLine.Validate(Quantity, 1);
                LJobJrnlLine.Validate("Unit Cost", (-1) * LPostedPaymentReconLine."Statement Amount");//Abs(LPostedPaymentReconLine."Statement Amount"));
                //LJobJrnlLine.Validate("Unit Price", Abs(LPostedPaymentReconLine."Statement Amount")); // not required
                LJobJrnlLine.Validate("Shortcut Dimension 1 Code", LPostedPaymentReconLine."Shortcut Dimension 1 Code");
                LJobJrnlLine.Validate("Shortcut Dimension 2 Code", LPostedPaymentReconLine."Shortcut Dimension 2 Code");
                LJobJrnlLine.Validate("Dimension Set ID", LPostedPaymentReconLine."Dimension Set ID");
                LJobJrnlLine."Auto Post" := true;
                LJobJrnlLine.insert;
                LPost := true;
            until LPostedPaymentReconLine.Next() = 0;
        If LPost then begin
            LJobJrnlLine.Reset();
            LJobJrnlLine.SetFilter("Journal Template Name", 'JOB');
            LJobJrnlLine.SetFilter("Journal Batch Name", 'DEFAULT');
            CODEUNIT.Run(CODEUNIT::"Job Jnl.-Post", LJobJrnlLine);
        end;
    end;
    //>>DD5323 ++11/12/24 // For creating project journal while posting Payment Journal Reconciliation //


    //<<DD5323 ++11/12/24 // For Removing dialog box while auto posting project journal //
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Jnl.-Post", 'OnCodeOnBeforeConfirm', '', false, false)]
    local procedure OnCodeOnBeforeConfirm(JobJnlLine: Record "Job Journal Line"; var IsHandled: Boolean)
    begin
        IF JobJnlLine."Auto Post" then
            IsHandled := true;
    end;
    //>>DD5323 ++11/12/24 // For Removing dialog box while auto posting project journal //


    var
        myInt: Integer;

    procedure CreatePostPurchaseInvoice(SalesHeadP: Record "Sales Header")
    var
        PurchHeaderL: Record "Purchase Header";
        PurchLineL: Record "Purchase Line";
        CustomerL: Record Customer;
        SalesReceivableSetupL: Record "Sales & Receivables Setup";
        SalesLineL: Record "Sales Line";
        PurchInvHeadL: Record "Purch. Inv. Header";
        PurchNo: Code[20];
    begin
        Clear(PurchNo);

        PurchHeaderL.Reset();
        PurchHeaderL.SetRange("Vendor Invoice No.", SalesHeadP."No.");
        if not PurchHeaderL.FindFirst() then begin
            PurchHeaderL.Init();
            PurchHeaderL.Validate("Document Type", PurchHeaderL."Document Type"::Invoice);
            PurchHeaderL."No." := '';
            PurchHeaderL.Insert(true);
            CustomerL.Get(SalesHeadP."Sell-to Customer No.");
            // CustomerL.TestField("Vendor No."); // DD5323 ++12/17/24 // commented as already the field validations are taken care initially // 
            PurchHeaderL.Validate("Buy-from Vendor No.", CustomerL."Vendor No.");
            PurchHeaderL.Validate("Posting Date", SalesHeadP."Posting Date");
            PurchHeaderL.Validate("Vendor Invoice No.", SalesHeadP."No.");
            PurchHeaderL.Validate("Auto Generated Invoice", true);
            PurchHeaderL.Validate("Tax Area Code", SalesHeadP."Tax Area Code");
            PurchHeaderL.Modify();
            PurchNo := PurchHeaderL."No.";

            SalesLineL.Reset();
            SalesLineL.SetCurrentKey("Line No.");
            SalesLineL.SetRange("Document Type", SalesHeadP."Document Type");
            SalesLineL.SetRange("Document No.", SalesHeadP."No.");
            SalesLineL.SetFilter(Type, '<>%1', SalesLineL.Type::"G/L Account");
            SalesLineL.SetAscending("Line No.", true);
            if SalesLineL.FindSet() then
                repeat
                    PurchLineL.Init();
                    PurchLineL.Validate("Document Type", PurchHeaderL."Document Type");
                    PurchLineL.Validate("Document No.", PurchHeaderL."No.");
                    PurchLineL.Validate("Line No.", FindLastUsedLineNo(PurchLineL."Document Type", PurchLineL."Document No.") + 10000);
                    PurchLineL.Validate(Type, SalesLineL.Type);
                    PurchLineL.Validate("No.", SalesLineL."No.");
                    PurchLineL.Validate(Quantity, SalesLineL."Purchase Quantity");
                    PurchLineL.Validate("Unit of Measure Code", SalesLineL."Unit of Measure Code");
                    PurchLineL.Validate("Tax Area Code", SalesLineL."Tax Area Code");
                    PurchLineL.Validate("Tax Group Code", SalesLineL."Tax Group Code");
                    PurchLineL.Validate("Dimension Set ID", SalesLineL."Dimension Set ID");
                    PurchLineL.Validate("Unit Cost", SalesLineL."Purchase Cost Per Unit");
                    PurchLineL.Validate("Direct Unit Cost", SalesLineL."Purchase Cost Per Unit");
                    PurchLineL.Insert();

                    InsertSalesLine(SalesHeadP, SalesLineL);
                until SalesLineL.Next() = 0;
            //end
            //else
            //PurchNo := PurchHeaderL."No.";

            CODEUNIT.Run(CODEUNIT::"Purch.-Post", PurchHeaderL);
            PurchInvHeadL.Reset();
            PurchInvHeadL.SetRange("Pre-Assigned No.", PurchNo);
            PurchInvHeadL.FindFirst();
            SalesHeadP."Posted Purchase Invoice No." := PurchInvHeadL."No.";
            SalesHeadP.AutoCreatePI := true;
            SalesHeadP.Modify();
        end;
    end;

    procedure FindLastUsedLineNo(PurchDocTypeP: Enum "Purchase Document Type"; PurchNoP: Code[20]): Integer
    var
        PurchLine: Record "Purchase Line";
    begin
        PurchLine.Reset();
        PurchLine.SetCurrentKey("Line No.");
        PurchLine.SetRange("Document Type", PurchDocTypeP);
        PurchLine.SetRange("Document No.", PurchNoP);
        PurchLine.SetAscending("Line No.", true);
        if PurchLine.FindLast() then
            exit(PurchLine."Line No.")
        else
            exit(0);
    end;

    procedure InsertSalesLine(SalesHeadP: Record "Sales Header"; SalesLineP: Record "Sales Line")
    var
        SalesLineL: Record "Sales Line";
        SalesReceivableSetup: Record "Sales & Receivables Setup";
        SalesLineL1: Record "Sales Line";
    begin
        SalesReceivableSetup.Get();
        // SalesReceivableSetup.TestField("Discount Account"); //// DD5323 ++12/17/24 // commented as already the field validations are taken care initially // 

        SalesLineL.Init();
        SalesLineL.Validate("Document Type", SalesHeadP."Document Type");
        SalesLineL.Validate("Document No.", SalesHeadP."No.");
        SalesLineL.Validate("Line No.", FindLastUsedSalesLineNo(SalesHeadP));
        SalesLineL.Validate(Type, SalesLineL.Type::"G/L Account");
        SalesLineL.Validate("No.", SalesReceivableSetup."Discount Account");
        SalesLineL.Validate(Quantity, -1 * SalesLineP.Quantity);
        SalesLineL.Validate("Unit Price", SalesLineP."Purchase Cost Per Unit");
        SalesLineL1.Reset();
        SalesLineL1.SetCurrentKey("Line No.");
        SalesLineL1.SetRange("Document Type", SalesHeadP."Document Type");
        SalesLineL1.SetRange("Document No.", SalesHeadP."No.");
        SalesLineL1.SetAscending("Line No.", true);
        if SalesLineL1.FindFirst() then begin
            SalesLineL.Validate("Unit of Measure Code", SalesLineL1."Unit of Measure Code");
            SalesLineL.Validate("Tax Area Code", SalesLineL1."Tax Area Code");
            SalesLineL.Validate("Tax Group Code", SalesLineL1."Tax Group Code");
            SalesLineL.Validate("Dimension Set ID", SalesLineL1."Dimension Set ID");
        end;
        SalesLineL."Primary Line No." := SalesLineP."Line No.";
        SalesLineL.Insert();
    end;

    procedure FindLastUsedSalesLineNo(SalesHeadP: Record "Sales Header"): Integer
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetCurrentKey("Line No.");
        SalesLine.SetRange("Document Type", SalesHeadP."Document Type");
        SalesLine.SetRange("Document No.", SalesHeadP."No.");
        SalesLine.SetAscending("Line No.", true);
        if SalesLine.FindLast() then
            exit(SalesLine."Line No." + 10000);
    end;

    procedure InsertSalesHeaderToHideDialogue(var PSaleHdr: Record "Sales Header"; PAutoCreateProjJrnl: Boolean)
    var
        myInt: Integer;
    begin
        PSaleHdr.AutoCreateJobJrnl := PAutoCreateProjJrnl;
        PSaleHdr.Modify();
    end;

    //<< DD5323 ++10/23/2025 // To skip fixed assets with zero book value in fixed asset detail report for Deposit book //
    [EventSubscriber(ObjectType::Report, Report::"Fixed Asset - Details", 'OnFixedAssetOnAfterGetRecordOnAfterCalcShouldSkipAsset', '', false, false)]
    local procedure OnFixedAssetOnAfterGetRecordOnAfterCalcShouldSkipAsset(FixedAsset: Record "Fixed Asset"; var ShouldSkipAsset: Boolean)
    var
        FADeprBook: Record "FA Depreciation Book";
        DeprBookCode: Code[10];
    begin
        // Hardcoded Depreciation Book Code
        DeprBookCode := 'Deposit';

        // Check if Book Value is greater than zero for the Deposit depreciation book
        if FADeprBook.Get(FixedAsset."No.", DeprBookCode) then begin
            FADeprBook.CalcFields("Book Value");
            if FADeprBook."Book Value" <= 0 then
                ShouldSkipAsset := true;
        end else
            ShouldSkipAsset := true; // Skip if no Deposit depreciation book record exists
    end;
    //>> DD5323 ++10/23/2025 // To skip fixed assets with zero book value in fixed asset detail report for Deposit book //
}