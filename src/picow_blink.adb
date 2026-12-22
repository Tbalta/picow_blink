with CYW43;
with RP.Flash;
procedure Picow_Blink is
begin
   CYW43.Init;

   loop
      CYW43.Set_GPIO (0, 1);
      delay 0.25;
      CYW43.Set_GPIO (0, 0);
      delay 0.25;
   end loop;
end Picow_Blink;
