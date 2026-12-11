page 78705 "BAC User Headline Segments"
{
    Caption = 'User Headline Segments';
    PageType = List;
    SourceTable = "BAC User Headline Segment";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Headline Segment Code"; Rec."Headline Segment Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'The code of the headline segment.';
                }
                field("Headline Segment Description"; Rec."Headline Segment Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'The description of the headline segment.';
                }
            }
        }
    }
}