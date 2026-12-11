page 78700 "BAC Headline Setup"
{
    Caption = 'Headline Setup';
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "BAC Headline Setup";
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            group(General)
            {
                ShowCaption = false;
                Visible = ShowEssentialBusinessHeadlinesWarning;
                field(EssentialBusinessHeadlinesWarningText; EssentialBusinessHeadlinesWarningText)
                {
                    Editable = false;
                    ShowCaption = false;
                    Visible = ShowEssentialBusinessHeadlinesWarning;
                    MultiLine = true;
                    Style = Ambiguous;
                }
            }
            group(Heading)
            {
                Caption = 'General';
                field("Default Message Text"; Rec."Default Message Text")
                {
                    Caption = 'Default Message Text';
                    ApplicationArea = All;
                    MultiLine = true;
                    ToolTip = 'Enter the Default Document Text to be shown on the Role Center - %1 in the text will insert the company name';
                }
                field("Default Message URL"; Rec."Default Message URL")
                {
                    Caption = 'Default Message URL';
                    ApplicationArea = All;
                    MultiLine = true;
                    ToolTip = 'Enter the URL to be used on the Role Center when clicking on the headline';
                }
            }
        }
        area(FactBoxes)
        {
            part(Logo; "BAC AL Logo FactBox")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Translations)
            {
                Caption = 'Translations';
                Promoted = true;
                PromotedCategory = Process;
                Image = List;
                RunObject = page "BAC Translations";
                RunPageLink = "Entry No." = const(0);
                ApplicationArea = All;
                ToolTip = 'Opens the translations page.';
            }
            action(HeadlinePageSelections)
            {
                Caption = 'Headline Page Selections';
                ToolTip = 'Define which headline pages should be included';
                Promoted = true;
                PromotedCategory = Process;
                Image = List;
                RunObject = page "BAC Headlines";
                ApplicationArea = All;
            }
            action(HeadlineSegments)
            {
                Caption = 'Headline Segments';
                ToolTip = 'Define the entities to receive messages e.g. departments';
                Promoted = true;
                PromotedCategory = Process;
                Image = List;
                RunObject = page "BAC Headline Segments";
                ApplicationArea = All;
            }
            action(UserSetup)
            {
                Caption = 'User Setup';
                ToolTip = 'Define Which Users belong to which segments';
                Promoted = true;
                PromotedCategory = Process;
                Image = List;
                RunObject = page "User Setup";
                ApplicationArea = All;
            }
            action(Messages)
            {
                Caption = 'Messages';
                ToolTip = 'Define the messages to be sent to each segment';
                Promoted = true;
                PromotedCategory = Process;
                Image = List;
                RunObject = page "BAC Headline Messages";
                ApplicationArea = All;
            }
            action("About Headline Messages")
            {
                Caption = 'About Headline Messages';
                RunObject = page "BAC About Headline Messages";
                Image = AboutNav;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Opens the about page for headline messages.';

            }
        }
    }

    var
        ShowEssentialBusinessHeadlinesWarning: Boolean;
        EssentialBusinessHeadlinesWarningText: Text;

    trigger OnOpenPage()
    var
        PublishedApp: Record "NAV App Installed App";
        EssentialBusinessHeadlinesWarningLbl: Label 'The Extension %1 is installed in the system. This will prevent the headline of the %2 to be shown. Uninstall Extension %1 to have the %2 shown. All other messages will still appear', Comment = '%1 = Extension Name, %2 = Headline Text';
    begin
        if not rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
        PublishedApp.SetRange("App ID", '2a89f298-7ffd-44a5-a7ce-e08dac98abce');
        ShowEssentialBusinessHeadlinesWarning := PublishedApp.FindFirst();
        if ShowEssentialBusinessHeadlinesWarning then
            EssentialBusinessHeadlinesWarningText := StrSubstNo(EssentialBusinessHeadlinesWarningLbl, PublishedApp.Name, Rec.FieldCaption("Default Message Text"));
    end;
}