tableextension 50323 "ML Course Extension" extends "ML Course"
{
    fields
    {
        field(50323; "ML Difficulty"; Integer)
        {
            Caption = 'Difficulty';
            DataClassification = CustomerContent;
            MinValue = 1;
            MaxValue = 10;
        }
        field(50324; "ML Passing Rate"; Decimal)
        {
            Caption = 'Passing Rate';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 100;
        }
        modify(Description)
        {
            Caption = 'Course Description';
        }
    }

    keys
    {
        key(MLDifficulty; "ML Difficulty")
        {
        }
    }

    fieldgroups
    {
        addlast(DropDown; "ML Difficulty")
        {
        }
    }
}
