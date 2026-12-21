page 50321 "ML Course Card"
{
    PageType = Card;
    SourceTable = "ML Course";
    Caption = 'Course Card';
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the course code.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the course name.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the course description.';
                }
            }

            group(Details)
            {
                Caption = 'Details';

                field(Duration; Rec.Duration)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the course duration in days.';
                }
                field(Price; Rec.Price)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the course price.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the course is active.';
                }
                field(CourseType; Rec."Course Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of course.';
                }
                field(InstructorCode; Rec."Instructor Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the instructor code.';
                }
                field(InstructorName; Rec."Instructor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the instructor name.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Resource)
            {
                ApplicationArea = All;
                Caption = 'Resource';
                ToolTip = 'Opens the resource assigned as instructor.';
                Image = Relationship;
                RunObject = page "Resource Card";
                RunPageLink = "No." = field("Instructor Code");
            }
        }
    }
}
