page 50352 "Multilanguage Example"
{
    // Los Caption, ToolTip y Label se extraen a XLIFF al compilar con TranslationFile.
    PageType = Card;
    Caption = 'Multilanguage Example';
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(Translation)
            {
                Caption = 'Translation';

                field(WelcomeMessage; WelcomeMessage)
                {
                    ApplicationArea = All;
                    Caption = 'Welcome Message';
                    ToolTip = 'Displays a translatable label.';
                    Editable = false;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        // El valor proviene de una Label, que también recibe una entrada en el XLIFF.
        WelcomeMessage := WelcomeTxt;
    end;

    var
        WelcomeMessage: Text[100];
        WelcomeTxt: Label 'Welcome to the course catalog.', Comment = 'Greeting shown on the multilanguage example page.';
}
