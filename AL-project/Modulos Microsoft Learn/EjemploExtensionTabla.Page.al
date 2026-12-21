page 50351 "Table Extension Example"
{
    // La página usa la tabla base; los campos adicionales proceden de una tableextension.
    PageType = Card;
    SourceTable = "ML Course";
    Caption = 'Course Extension Details';
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(BaseCourse)
            {
                Caption = 'Base Course';

                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the course code from the base table.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the course name from the base table.';
                }
            }

            // Estos campos se añaden a ML Course sin modificar su definición original.
            group(ExtendedCourse)
            {
                Caption = 'Fields Added by the Extension';

                field(Difficulty; Rec."ML Difficulty")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the difficulty added by the table extension.';
                }
                field(PassingRate; Rec."ML Passing Rate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the passing rate added by the table extension.';
                }
            }
        }
    }
}
