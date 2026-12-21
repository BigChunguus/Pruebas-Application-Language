page 50322 "ML Course List"
{
    PageType = List;
    SourceTable = "ML Course";
    Caption = 'Course List';
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = false;
    CardPageId = "ML Course Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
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
                field(Price; Rec.Price)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the course price.';
                }
                field(InstructorName; Rec."Instructor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the instructor name.';
                }
            }
        }
    }
}
