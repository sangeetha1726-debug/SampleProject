pageextension 50122 "FA Ledger Entries Ext" extends "FA Ledger Entries"
{
    layout
    {
        modify(Description)
        {
            trigger OnDrillDown()
            var
                UpdateFALedger: Page "Update FA Ledger";
            begin
                UpdateFALedger.SetTableView(Rec);
                UpdateFALedger.LookupMode := true;
                if not (UpdateFALedger.RunModal() = Action::LookupOK) then;
                CurrPage.Update(false);
            end;
        }
        modify("FA Posting Date")
        {
            Editable = false;
        }
        modify("FA No.")
        {
            Editable = false;
        }
        modify("Posting Date")
        {
            Editable = false;
        }
        modify("Document Type")
        {
            Editable = false;
        }
        modify("Document No.")
        {
            Editable = false;
        }
        modify("Depreciation Book Code")
        {
            Editable = false;
        }
        modify("FA Posting Category")
        {
            Editable = false;
        }
        modify("FA Posting Type")
        {
            Editable = false;
        }
        modify(Amount)
        {
            Editable = false;
        }
        modify("Debit Amount")
        {
            Editable = false;
        }
        modify("Credit Amount")
        {
            Editable = false;
        }
        modify("Reclassification Entry")
        {
            Editable = false;
        }
        modify("Index Entry")
        {
            Editable = false;
        }
        modify("No. of Depreciation Days")
        {
            Editable = false;
        }
        modify("Bal. Account Type")
        {
            Editable = false;
        }
        modify("Bal. Account No.")
        {
            Editable = false;
        }
        modify("User ID")
        {
            Editable = false;
        }
        modify("Source Code")
        {
            Editable = false;
        }
        modify("Reason Code")
        {
            Editable = false;
        }
        modify(Reversed)
        {
            Editable = false;
        }
        modify("Reversed by Entry No.")
        {
            Editable = false;
        }
        modify("Reversed Entry No.")
        {
            Editable = false;
        }
        modify("G/L Entry No.")
        {
            Editable = false;
        }
        modify("Entry No.")
        {
            Editable = false;
        }
    }

    actions
    {

        addlast(processing)
        {
            action(EditList)
            {
                ApplicationArea = All;
                Caption = 'Edit List';
                Image = EditLines;
                ToolTip = 'Edit the list of fixed asset ledger entries.';
                trigger OnAction()
                begin
                    CurrPage.Editable := true;
                end;
            }
        }
    }

    var
        myInt: Integer;
}