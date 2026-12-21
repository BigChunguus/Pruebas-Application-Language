page 50331 "Customer Overview List"
{
    PageType = List;
    SourceTable = "Customer Overview";
    Caption = 'Customer Overview List';
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(EntryNo; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the summary entry number.';
                }
                field(CustomerNo; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer number.';
                }
                field(CustomerName; Rec."Customer Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer name.';
                }
                field(SourceCode; Rec."Source Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the source code.';
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total amount for this customer and source code.';
                }
                field(LastRunDate; Rec."Last Run Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the summary was created.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ImportRecords)
            {
                ApplicationArea = All;
                Caption = 'Import Records';
                ToolTip = 'Summarizes customer ledger entries by source code.';
                Image = Import;

                trigger OnAction()
                var
                    CustomerOverviewMgmt: Codeunit "Customer Overview Mgmt";
                begin
                    CustomerOverviewMgmt.Run();
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
