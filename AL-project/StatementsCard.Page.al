//Tercer ejercicio del curso
page 50112 "Statements Card"
{
    // Configuración general de la página.
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    Caption = 'Statements Card';

    layout
    {
        area(Content)
        {
            // Grupo donde el usuario introduce la dificultad.
            group(Entrada)
            {
                Caption = 'Entrada';

                field(Dificultad; Dificultad)
                {
                    ApplicationArea = All;
                    Caption = 'Dificultad';
                    ToolTip = 'Introduce la dificultad del curso, del 1 al 10.';

                    // Se ejecuta al validar el valor introducido.
                    trigger OnValidate()
                    begin
                        // Calcula el nivel y la formación recomendada.
                        GetSuggestion();
                    end;
                }
            }

            // Grupo donde se muestran los resultados.
            group(Salida)
            {
                Caption = 'Salida';

                field(Sugerencia; Sugerencia)
                {
                    ApplicationArea = All;
                    Caption = 'Sugerencia';
                    ToolTip = 'Muestra la formación recomendada.';
                    Editable = false;
                }

                field(Nivel; Nivel)
                {
                    ApplicationArea = All;
                    Caption = 'Nivel';
                    ToolTip = 'Muestra el nivel de dificultad del curso.';
                    Editable = false;
                }
            }
        }
    }

    // Variables globales utilizadas en los campos de la página.
    var
        Nivel: Text[30];
        Sugerencia: Text[80];
        Dificultad: Integer;

    // Procedimiento local que determina el nivel y la formación adecuada.
    local procedure GetSuggestion()
    begin
        // Limpia los resultados anteriores.
        Nivel := '';
        Sugerencia := '';

        // Comprueba la dificultad y asigna los resultados correspondientes.
        case Dificultad of
            1 .. 5:
                begin
                    // Dificultad baja: nivel principiante.
                    Nivel := 'Principiante';
                    Sugerencia := 'Formación e-Learning o a distancia';
                end;
            6 .. 8:
                begin
                    // Dificultad media: nivel intermedio.
                    Nivel := 'Intermedio';
                    Sugerencia := 'Asistir a formación presencial';
                end;
            9 .. 10:
                begin
                    // Dificultad alta: nivel avanzado.
                    Nivel := 'Avanzado';
                    Sugerencia := 'Formación presencial y autoestudio';
                end;
        end;
    end;
}
