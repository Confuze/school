--
-- zad2.adb Jan Suchanek
--

with Ada.Text_IO;         use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;

procedure Zad2 is

   function Is_Prime (X : Integer) return Boolean is
      I : Integer := 3;
   begin
      if X < 2 then
         return False;
      end if;
      if X mod 2 = 0 then
         return X = 2;
      end if;

      while I <= X / I loop
         if X mod I = 0 then
            return False;
         end if;
         I := I + 2;
      end loop;
      return True;
   end Is_Prime;

   X : Integer;
begin
   Put_Line ("Podaj liczbę do sprawdzenia");
   Get (X);

   Put ("Liczba ");
   Put (X, Width => 0);
   if Is_Prime (X) then
      Put_Line (" jest pierwsza");
   else
      Put_Line (" nie jest pierwsza");
   end if;
end Zad2;
