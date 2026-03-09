pageextension 50120 MyExtension extends "Posted Purchase Invoice Lines"
{
    layout
    {
        addafter("Job No.")
        {
            field("Job Task No."; Rec."Job Task No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number of the related project task.';
            }
            field("Job Planning Line No."; Rec."Job Planning Line No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number of the related job planning line.';
            }
        }

    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}