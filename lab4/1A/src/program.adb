with Ada.Command_Line;    use Ada.Command_Line;
with Ada.Text_IO;         use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;
with Primes;              use Primes;

procedure Program is
   N : Natural;
begin
   if Argument_Count /= 2 then
      Put_Line (Standard_Error, "Poprawne uzycie: program <pn|pr|ip> <liczba>");
      Set_Exit_Status (Failure);
      return;
   end if;

   N := Natural'Value (Argument (2));

   if Argument (1) = "pn" then
      Put (Prime_Numbers (N), Width => 0);
      New_Line;
   elsif Argument (1) = "pr" then
      Put (Prime (N), Width => 0);
      New_Line;
   elsif Argument (1) = "ip" then
      if Is_Prime (N) then
         Put_Line ("True");
      else
         Put_Line ("False");
      end if;
   else
      Put_Line (Standard_Error, "Nieznana komenda: " & Argument (1));
      Set_Exit_Status (Failure);
   end if;
end Program;
