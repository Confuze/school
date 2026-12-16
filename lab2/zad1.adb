--
-- zad1.adb Jan Suchanek
--

with Ada.Text_IO;         use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;

procedure Zad1 is
   function Gcd (A, B : Integer) return Integer is
      X    : Integer := abs A;
      Y    : Integer := abs B;
      Temp : Integer;
   begin
      while Y > 0 loop
         Temp := X mod Y;
         X := Y;
         Y := Temp;
      end loop;
      return X;
   end Gcd;

   X, Y : Integer;
begin
   Put_Line ("Podaj dwie liczby");
   Get (X);
   Get (Y);

   Put ("NWD(");
   Put (X, Width => 0);
   Put (", ");
   Put (Y, Width => 0);
   Put (") = ");
   Put (Gcd (X, Y), Width => 0);
   New_Line;
end Zad1;
