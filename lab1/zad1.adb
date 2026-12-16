--
-- zad1.adb Jan Suchanek
--

with Ada.Text_IO;         use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;

procedure Zad1 is
   X, Y           : Integer;
   Copy_X, Copy_Y : Integer;
   Temp           : Integer;
begin
   Put_Line ("Podaj dwie liczby");
   Get (X);
   Get (Y);
   Copy_X := X;
   Copy_Y := Y;
   X := abs X;
   Y := abs Y;

   while Y > 0 loop
      Temp := X mod Y;
      X := Y;
      Y := Temp;
   end loop;

   Put ("NWD(");
   Put (Copy_X, Width => 0);
   Put (", ");
   Put (Copy_Y, Width => 0);
   Put (") = ");
   Put (X, Width => 0);
   New_Line;
end Zad1;
