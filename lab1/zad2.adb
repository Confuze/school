--
-- zad2.adb Jan Suchanek
--

with Ada.Text_IO;                       use Ada.Text_IO;
with Ada.Float_Text_IO;                 use Ada.Float_Text_IO;
with Ada.Numerics.Elementary_Functions; use Ada.Numerics.Elementary_Functions;

procedure Zad2 is
   A, B, C : Float;
   Disc    : Float;
   D       : Float;
   X1, X2  : Float;
begin
   Put_Line ("podaj współczynniki a, b, c");
   Get (A);
   Get (B);
   Get (C);

   Disc := B * B - 4.0 * A * C;

   if A = 0.0 then
      if B = 0.0 then
         if C = 0.0 then
            Put_Line ("nieskończenie wiele rozwiązań");
         else
            Put_Line ("brak rozwiązań");
         end if;
      else
         Put ("x = ");
         Put (-C / B, Fore => 1, Aft => 6, Exp => 0);
         New_Line;
      end if;
   elsif Disc >= 0.0 then
      D := Sqrt (Disc);
      X1 := (-B - D) / (2.0 * A);
      X2 := (-B + D) / (2.0 * A);
      if Disc = 0.0 then
         Put ("x = ");
         Put (X1, Fore => 1, Aft => 6, Exp => 0);
         New_Line;
      else
         Put ("x = ");
         Put (X1, Fore => 1, Aft => 6, Exp => 0);
         New_Line;
         Put_Line ("lub");
         Put ("x = ");
         Put (X2, Fore => 1, Aft => 6, Exp => 0);
         New_Line;
      end if;
   else
      Put_Line ("brak rozwiązań");
   end if;
end Zad2;
