tableextension 50124 JobJrnlLine extends "Job Journal Line"
{
    fields
    {
        field(50000; "Auto Post"; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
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