tableextension 50120 VLE extends "Vendor Ledger Entry"
{
    fields
    {
        field(50100; "IDD Expiry Date"; Date)
        {
            Caption = 'IDD Expiry Date';
            FieldClass = FlowField;
            CalcFormula = lookup(Vendor."IDD Expiry Date" where("No." = field("Vendor No.")));
        }

        field(50101; "IDD Expired"; Boolean)
        {
            Caption = 'IDD Expired';
            FieldClass = FlowField;
            CalcFormula = lookup(Vendor."IDD Expired" where("No." = field("Vendor No.")));
        }
    }

    keys
    {
        // Add changes to keys here
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
}