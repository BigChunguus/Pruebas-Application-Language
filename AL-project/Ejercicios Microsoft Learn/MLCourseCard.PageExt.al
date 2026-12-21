pageextension 50324 "ML Course Card Extension" extends "ML Course Card"
{
    layout
    {
        addlast(Content)
        {
            group(TrainingDetails)
            {
                Caption = 'Training Details';

                field(MLDifficulty; Rec."ML Difficulty")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the course difficulty from 1 to 10.';
                }
                field(MLPassingRate; Rec."ML Passing Rate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the passing rate percentage.';
                }
            }
        }
    }
}
