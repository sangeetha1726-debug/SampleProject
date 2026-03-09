page 50100 "Update FA Ledger"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "FA Ledger Entry";
    Permissions = TableData "FA Ledger Entry" = rm;

    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Caption = 'Description';
                    Editable = false;
                }
                field(NewDescription; NewDescription)
                {
                    ApplicationArea = All;
                    Caption = 'New Description';
                }
            }
        }
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if NewDescription <> '' then
            if Confirm('Do you want to update the Description with the New Description?', false) then begin
                Rec.Description := NewDescription;
                Rec.Modify(true);
            end;
    end;

    var
        Description: Text[100];
        NewDescription: Text[100];


    procedure PassDescription(): Text[100]
    begin
        exit(NewDescription);
    end;
}