page 50350 "Page Concepts Example"
{
    // Esta ficha muestra cómo se combinan las propiedades, el diseño y las acciones.
    PageType = Card;
    SourceTable = "ML Course";
    Caption = 'Course Details';
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            // Los grupos organizan controles relacionados en la página.
            group(General)
            {
                Caption = 'General Information';

                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique course code.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the course name.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Describes the course.';
                }
            }

            group(Details)
            {
                Caption = 'Course Details';

                field(Duration; Rec.Duration)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the duration in days.';
                }
                field(Price; Rec.Price)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the course price.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            // RunObject abre la lista y deja que Business Central gestione su navegación.
            action(OpenCourseList)
            {
                ApplicationArea = All;
                Caption = 'Open Course List';
                ToolTip = 'Opens the list of courses.';
                Image = List;
                RunObject = page "ML Course List";
            }
        }
    }
}
