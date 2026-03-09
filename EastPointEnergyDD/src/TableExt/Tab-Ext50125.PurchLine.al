tableextension 50125 MyExtension extends "Purchase Line"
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